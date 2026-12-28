#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
search.py -- 源码形状自动搜索器 (source-shape search for byte-exact decompilation)

背景
----
agbcc 是确定性的：同一份源码永远产出同一段机器码。因此"猜原始作者怎么写的"
可以转化成搜索问题：把源码里**不确定的形状**参数化，穷举组合，逐个编译、
与 ROM 逐字节比对，命中即停。

用法
----
    python search.py --addr 0x08025890 --size 0x14 --tmpl t/0890.tmpl
    python search.py --help

模板语言
--------
模板就是一个 .cc 文件，但可以用占位符和维度声明：

    //! ret   = void | u32 | bool          # 维度声明（写在文件头部）
    //! field = self->unk_04 | ((u8*)self)[4]
    #include "prelude.h"                  # 会被忽略（预置前导已注入）

    struct S { u8 pad[4]; u16 unk_04; };

    EC {{ret}} func_08025890(S * self)
    {
        i32 v = {{field}};
        if (v <= 8) return 1;
        return 0;
    }

* `//! name = opt1 | opt2 | opt3`  定义维度。`|` 分隔选项，左侧优先尝试。
* `{{name}}`                       占位符。**同名占位符全局联动**（同一选项）。
* `//! name = @lib:xxx`            引用内置维度库（见 `--list-dims`）。
* 以 `#include` 开头的行会被丢弃：前导（prelude.h 的预处理结果）由工具注入。
* 以 `//!` 开头的行不会出现在生成的源码里。
* 宏 `EC` 会被文本替换成 `extern "C"`（前导已预处理，不再跑 cpp，省 ~36ms/次）。

命中判据
--------
生成的 .text 与 ROM 在 [addr, addr+size) 上逐字节相同。允许一种放宽：
若生成结果比目标短，且 ROM 多出来的尾巴全是 0x00（函数尾部对齐填充），也算命中。
--strict 关闭这一放宽。

失败时
------
输出"最接近的 3 个候选"：首个差异字节偏移、半字序列相似度、候选源码文件。
加 --dump-all 可以把所有候选按接近度排序落盘。

示例
----
    # 1) 看内置维度库
    python search.py --list-dims

    # 2) 跑一个模板
    python search.py --addr 0x0802310C --size 0x3C --tmpl t/310C.tmpl -j 8

    # 3) 只看会展开多少个组合，不编译
    python search.py --addr 0x0802310C --size 0x3C --tmpl t/310C.tmpl --dry-run

退出码
------
    0  命中          2  未命中        3  参数/模板错误        4  工具链错误
"""

import argparse
import hashlib
import itertools
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

# --------------------------------------------------------------------------- #
# 路径与工具链常量
# --------------------------------------------------------------------------- #

ROOT = Path(__file__).resolve().parents[3] if '__file__' in globals() else Path(r'D:\Gba')
if not (ROOT / 'vendor' / 'agbcc').is_dir():
    ROOT = Path(r'D:\Gba')

RECON = ROOT / 'recon' / 'fomt_cn'
ROM_PATH = RECON / 'rom' / 'HMCN_original.gba'
BASE = 0x08000000

AGBCC = ROOT / 'vendor' / 'agbcc' / 'bin'
AUTO = Path(__file__).resolve().parent

CPPFLAGS = ['-I', str(ROOT / 'vendor' / 'agbcc' / 'include'),
            '-I', str(ROOT / 'vendor' / 'libagbc++'),
            '-I', str(ROOT / 'vendor' / 'libsix' / 'include'),
            '-iquote', str(ROOT), '-iquote', str(ROOT / 'include'),
            '-Wno-trigraphs', '-fno-exceptions']
CXXFLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks',
            '-g', '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-Werror',
            '-O2', '-fhex-asm']

ROM = None            # lazy
PRELUDE = None        # lazy (in-process)
PRELUDE_TXT = ''      # 预处理的 prelude 文本（worker 里填）

# --------------------------------------------------------------------------- #
# 内置维度库（来自 decSkill.md §4 的规律清单）
# --------------------------------------------------------------------------- #

DIM_LIB = {
    # 返回类型
    'ret': ['u32', 'void', 'bool', 'i32', 'u16', 's32'],
    'ret_bool': ['u32', 'bool', 'i32'],

    # 参数类型
    'param': ['void * self', 'u8 * self', 'Entity_080E64C8 * self',
              'AActorEntity * self'],
    'param_void': ['void * self', 'u8 * self', 'u32 self'],

    # 字段访问形式：结构体 / 裸指针常量偏移 / 经局部指针变量
    'field_access': ['self->unk_{off}', '((u8 *)self)[{off}]',
                     '*(u16 *)((u8 *)self + {off})'],

    # 有符号中转
    'sign_tmp': ['i32 v = {load};', 'u32 v = {load};', ''],
    'cmp_signed': ['v <= 8', '(i32)v <= 8', 'v < 9'],

    # 控制流
    'ctrl': ['switch', 'if', 'if_elseif'],

    # 返回形式
    'ret_form': ['if (c) return a; return b;', 'return c ? a : b;',
                 'if (c) return a;\n    else return b;'],

    # 循环
    'loop': ['for', 'while'],
}


def _lib(name):
    key = name[len('@lib:'):] if name.startswith('@lib:') else name
    if key not in DIM_LIB:
        raise SystemExit('未知内置维度: %r（见 --list-dims）' % name)
    return DIM_LIB[key]


# --------------------------------------------------------------------------- #
# 工具链
# --------------------------------------------------------------------------- #

def _run(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True,
                          errors='replace', **kw)


def load_rom():
    global ROM
    if ROM is None:
        ROM = ROM_PATH.read_bytes()
    return ROM


def get_prelude(cache: Path | None = None) -> str:
    """把 prelude.h 预处理成纯文本，整个搜索过程复用。"""
    global PRELUDE
    if PRELUDE is not None:
        return PRELUDE
    if cache is not None and cache.exists():
        PRELUDE = cache.read_text(encoding='utf-8', errors='replace')
        return PRELUDE
    tmp = AUTO / 'work' / '_prelude.cc'
    tmp.parent.mkdir(parents=True, exist_ok=True)
    tmp.write_text('#include "prelude.h"\n', encoding='utf-8')
    r = _run(['cpp', *CPPFLAGS, str(tmp)])
    if r.returncode:
        raise SystemExit('prelude 预处理失败:\n' + r.stderr[:2000])
    PRELUDE = r.stdout
    if cache is not None:
        cache.write_text(PRELUDE, encoding='utf-8', errors='replace')
    return PRELUDE


EC_RE = re.compile(r'\bEC\b')

# --------------------------------------------------------------------------- #
# 极简 ELF32 解析 + 重定位手打
#
# 为什么不用 arm-none-eabi-ld：它对 --defsym 出来的绝对符号一律当作 ARM 态，
# 会插入 __X_from_thumb 互调用桩，bl 位移就错了（实测差 0x5E 字节）。
# 自己按 R_ARM_THM_CALL / R_ARM_ABS32 打补丁既准确又快（省掉 ld+objcopy 两次
# 进程启动，约 12ms/候选）。
# --------------------------------------------------------------------------- #

SHT_REL, SHT_SYMTAB, SHT_STRTAB = 9, 2, 3
SHF_EXECINSTR = 0x4
R_ARM_ABS32, R_ARM_THM_CALL = 2, 10


def _u16(b, o):
    return b[o] | (b[o + 1] << 8)


def _u32(b, o):
    return b[o] | (b[o + 1] << 8) | (b[o + 2] << 16) | (b[o + 3] << 24)


def _elf_sections(data):
    shoff = _u32(data, 0x20)
    shentsize = _u16(data, 0x2E)
    shnum = _u16(data, 0x30)
    shstrndx = _u16(data, 0x32)
    secs = []
    for i in range(shnum):
        o = shoff + i * shentsize
        secs.append(dict(name_off=_u32(data, o), type=_u32(data, o + 4),
                         flags=_u32(data, o + 8), addr=_u32(data, o + 12),
                         offset=_u32(data, o + 16), size=_u32(data, o + 20),
                         link=_u32(data, o + 24), info=_u32(data, o + 28),
                         entsize=_u32(data, o + 36)))
    stroff = secs[shstrndx]['offset']
    for s in secs:
        e = data.index(b'\x00', stroff + s['name_off'])
        s['name'] = data[stroff + s['name_off']:e].decode('latin1')
    return secs


def _elf_symbols(data, secs):
    symtab = next((s for s in secs if s['type'] == SHT_SYMTAB), None)
    if symtab is None:
        return []
    strtab = secs[symtab['link']]
    out = []
    n = symtab['size'] // 16
    for i in range(n):
        o = symtab['offset'] + i * 16
        name_off = _u32(data, o)
        e = data.index(b'\x00', strtab['offset'] + name_off)
        name = data[strtab['offset'] + name_off:e].decode('latin1')
        out.append(dict(name=name, value=_u32(data, o + 4),
                        size=_u32(data, o + 8), info=data[o + 12],
                        shndx=_u16(data, o + 14)))
    return out


def _enc_bl(imm: int) -> bytes:
    """Thumb BL 编码。imm = 目标 - (P + 4)，必须是偶数。"""
    if imm & 1:
        raise ValueError('bl 目标不是半字对齐')
    S = (imm >> 24) & 1
    I1 = (imm >> 23) & 1
    I2 = (imm >> 22) & 1
    imm10 = (imm >> 12) & 0x3FF
    imm11 = (imm >> 1) & 0x7FF
    J1 = (~(I1 ^ S)) & 1
    J2 = (~(I2 ^ S)) & 1
    hw1 = 0xF000 | (S << 10) | imm10
    hw2 = 0xF800 | (J1 << 13) | (J2 << 11) | imm11
    return bytes([hw1 & 0xFF, hw1 >> 8, hw2 & 0xFF, hw2 >> 8])


def patch_object(data: bytes, base_addr: int, syms: dict,
                 func_name: str | None = None):
    """解析 .o，按重定位把 .text 打成"已链接到 base_addr"的样子。

    返回 (text_bytes_from_func_start, func_offset_in_text)
    重定位的 addend 一律按 0 处理——我们只生成直接调用 / 直接取地址。
    """
    secs = _elf_sections(data)
    text = next((s for s in secs if s['name'] == '.text'), None)
    if text is None:
        return None, 0
    blob = bytearray(data[text['offset']:text['offset'] + text['size']])
    symtab = _elf_symbols(data, secs)

    for s in secs:
        if s['type'] != SHT_REL or s['info'] != secs.index(text):
            continue
        for i in range(s['size'] // 8):
            o = s['offset'] + i * 8
            roff = _u32(data, o)
            rinfo = _u32(data, o + 4)
            stype = rinfo & 0xFF
            symidx = rinfo >> 8
            if symidx == 0 or symidx >= len(symtab):
                continue
            name = symtab[symidx]['name']
            if name not in syms:
                raise KeyError(name)
            S = syms[name]
            P = base_addr + roff
            if stype == R_ARM_THM_CALL:
                blob[roff:roff + 4] = _enc_bl(S - (P + 4))
            elif stype == R_ARM_ABS32:
                blob[roff:roff + 4] = (S & 0xFFFFFFFF).to_bytes(4, 'little')
            else:
                raise ValueError('未支持的重定位类型 %d (%s)' % (stype, name))

    off = 0
    if func_name:
        for sym in symtab:
            if sym['name'] == func_name:
                # 可重定位目标里 Thumb 函数符号的 st_value 带 bit0（Thumb 位）
                off = sym['value'] & ~1
                break
    return bytes(blob[off:]), off


def strip_comments(text: str) -> str:
    """喂给 agbcp 的是".i"(预处理后)输入，它不再识别注释——必须自己剥掉。
    保留换行以维持行号，字符串/字符字面量原样保留。"""
    out = []
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c in '"\'':
            q = c
            out.append(c)
            i += 1
            while i < n:
                out.append(text[i])
                if text[i] == '\\' and i + 1 < n:
                    out.append(text[i + 1])
                    i += 2
                    continue
                if text[i] == q:
                    i += 1
                    break
                i += 1
            continue
        if c == '/' and i + 1 < n and text[i + 1] == '/':
            while i < n and text[i] != '\n':
                i += 1
            continue
        if c == '/' and i + 1 < n and text[i + 1] == '*':
            i += 2
            while i + 1 < n and not (text[i] == '*' and text[i + 1] == '/'):
                if text[i] == '\n':
                    out.append('\n')
                i += 1
            i = min(i + 2, n)
            continue
        out.append(c)
        i += 1
    return ''.join(out)


def expand_macros(body: str) -> str:
    """前导已预处理，故 body 里残留的 EC 需要手工展开。"""
    return EC_RE.sub('extern "C"', body)


class Toolchain:
    """每个进程一份，独占自己的 work 目录，避免并发互踩。"""

    def __init__(self, tag: str, keep: bool = False):
        self.dir = AUTO / 'work' / tag
        self.dir.mkdir(parents=True, exist_ok=True)
        self.keep = keep

    def compile(self, body: str, addr: int, syms: dict) -> tuple:
        """返回 (bytes|None, err|None)。"""
        d = self.dir
        i = d / 'c.i'
        s = d / 'c.s'
        o = d / 'c.o'

        i.write_text(PRELUDE_TXT + '\n' + expand_macros(strip_comments(body)),
                     encoding='utf-8', errors='replace')
        r = _run([str(AGBCC / 'agbcp.exe'), *CXXFLAGS, '-o', str(s), str(i)])
        if r.returncode:
            return None, (r.stderr or r.stdout)[:600]

        r = _run(['arm-none-eabi-as', '-mcpu=arm7tdmi', '-mthumb-interwork',
                  str(s), '-o', str(o)])
        if r.returncode:
            return None, (r.stderr or '')[:600]

        try:
            got, _off = patch_object(o.read_bytes(), addr, syms,
                                     'func_%08X' % addr)
        except KeyError as e:
            return None, 'undefined symbol: %s' % e
        except Exception as e:                      # noqa: BLE001
            return None, 'reloc patch failed: %s' % e
        if got is None:
            return None, 'no .text'
        return got, None

    def cleanup(self):
        if self.keep:
            return
        for p in self.dir.glob('c.*'):
            try:
                p.unlink()
            except OSError:
                pass


# --------------------------------------------------------------------------- #
# 模板
# --------------------------------------------------------------------------- #

PH_RE = re.compile(r'\{\{\s*([A-Za-z_][A-Za-z0-9_]*)\s*\}\}')
DIR_RE = re.compile(r'^\s*//!\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.+?)\s*$')
REQ_RE = re.compile(
    r'^\s*//!\s*require\s*=\s*([A-Za-z_]\w*)(?:#(\d+))?\s*->\s*'
    r'([A-Za-z_]\w*)(?:#(\d+)(?:,(\d+))*)?\s*$')
SYM_RE = re.compile(r'^//!\s*sym\s+([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(0x[0-9A-Fa-f]+|\d+)\s*$')
AUTO_SYM_RE = re.compile(r'\b(?:func|c)_([0-9A-Fa-f]{8})\b')
FORBID_RE = re.compile(
    r'^\s*//!\s*forbid\s*=\s*([A-Za-z_]\w*)#(\d+)\s*$')

# agbcc 为"间接函数调用"生成的辅助符号（见 decSkill §4.4），全项目地址固定
DEFAULT_SYMS = {'_call_via_r1': 0x080D30C8}
DROP_RE = re.compile(r'^\s*#\s*include\b')


class Template:
    def __init__(self, text: str, shuffle_seed=None):
        self.shuffle_seed = shuffle_seed
        self.dims = {}
        self.order = []
        self.syms = {}
        self.rules = []          # (when_dim, when_val, then_dim, allowed set)
        self.forbid = set()      # {(dim, idx)} 永不参与枚举
        body_lines = []
        for lineno, line in enumerate(text.splitlines(), 1):
            m = SYM_RE.match(line)
            if m:
                self.syms[m.group(1)] = int(m.group(2), 0)
                continue
            m = FORBID_RE.match(line)
            if m:
                self.forbid.add((m.group(1), int(m.group(2))))
                continue
            m = REQ_RE.match(line)
            if m:
                wd, wi, td, ti, _ = m.group(1), m.group(2), m.group(3), m.group(4), None
                if wi is None:
                    raise SystemExit('模板第 %d 行: 约束请用序号写法 '
                                     '`//! require = 维度#序号 -> 维度#序号,序号`' % lineno)
                allowed = {int(x) for x in re.findall(r'#(\d+)', line.split('->')[1])}
                self.rules.append((wd, int(wi), td, allowed))
                continue
            m = DIR_RE.match(line)
            if m:
                name, spec = m.group(1), m.group(2)
                # '|' 分隔选项；C 代码里的 '||' 要写成 '\|\|' 转义。
                # 选项里允许 \n \t 转义，用于单行写多语句的维度
                parts = re.split(r'(?<!\\)\|', spec)
                opts = [o.strip().replace('\\n', '\n').replace('\\t', '\t')
                        .replace('\\|', '|') for o in parts]
                if len(opts) == 1 and (opts[0].startswith('@lib:')
                                       or opts[0] in DIM_LIB):
                    opts = list(_lib(opts[0]))
                if name in self.dims and self.dims[name] != opts:
                    raise SystemExit('模板第 %d 行: 维度 %r 重复定义且不一致'
                                     % (lineno, name))
                if name not in self.dims:
                    self.dims[name] = opts
                    self.order.append(name)
                continue
            if DROP_RE.match(line):
                continue
            body_lines.append(line)
        self.body = '\n'.join(body_lines)

        used = []
        for m in PH_RE.finditer(self.body):
            if m.group(1) not in used:
                used.append(m.group(1))
        # 维度选项里可以引用别的维度（如 load 引用 {{field}}），传递闭包
        changed = True
        while changed:
            changed = False
            for n in list(used):
                for opt in self.dims.get(n, ()):
                    for m in PH_RE.finditer(opt):
                        if m.group(1) not in used:
                            used.append(m.group(1))
                            changed = True
        missing = [u for u in used if u not in self.dims]
        if missing:
            raise SystemExit('模板用了未定义的占位符: %s' % ', '.join(missing))
        unused = [d for d in self.dims if d not in used]
        if unused:
            print('warning: dimension(s) declared but unused in body: %s'
                  % ', '.join(unused), file=sys.stderr)
        self.used = used
        self._build_axes()

    def _build_axes(self):
        # 只对**实际用到**的维度做笛卡尔积，且按正文出现顺序
        self.axes = [[(n, o) for o in self.dims[n]] for n in self.used]
        self.total = 1
        for a in self.axes:
            self.total *= len(a)

    def _ok(self, idx: dict) -> bool:
        """idx = {维度名: 选项序号}；检查是否满足 //! require 约束。"""
        for wd, wi, td, allowed in self.rules:
            for d, i in self.forbid:
                if idx.get(d) == i:
                    return False
            if idx.get(wd) != wi:
                continue
            if td in idx and idx[td] not in allowed:
                return False
        return True

    def override(self, name: str, value: str):
        """--set：把某个维度钉成单一取值。"""
        if name not in self.dims:
            raise SystemExit('--set: 模板里没有维度 %r' % name)
        self.dims[name] = [value]
        self._build_axes()

    def auto_syms(self, target_addr: int) -> dict:
        """符号名 func_XXXXXXXX / c_XXXXXXXX 自带地址，直接当 --defsym 用，
        省得每个模板手写。目标函数自己除外（它是要生成的那个）。"""
        out = dict(DEFAULT_SYMS)
        out.update(self.syms)
        for m in AUTO_SYM_RE.finditer(self.body + '\n'
                                      + '\n'.join(o for v in self.dims.values()
                                                  for o in v)):
            name = m.group(0)
            a = BASE | int(m.group(1), 16)
            if a == target_addr:
                continue
            out.setdefault(name, a)
        return out

    def render(self, combo) -> str:
        """多次替换以支持维度选项里嵌套别的 {{dim}}。"""
        vals = dict(combo)
        def sub(m):
            return vals[m.group(1)]
        text = self.body
        for _ in range(6):
            new = PH_RE.sub(sub, text)
            if new == text:
                break
            text = new
        return text

    def combos(self):
        """按 --shuffle 决定枚举顺序：不洗牌时按"最可能优先"的字典序；
        洗牌时给出与选项排列无关的随机顺序，用于诚实测量"期望试多少次"。"""
        allc = list(itertools.product(*self.axes)) if self.axes else [()]
        if self.rules or self.forbid:
            before = len(allc)
            allc = [c for c in allc if self._ok(
                {n: self.dims[n].index(v) for n, v in c})]
            if getattr(self, 'verbose', False) or not allc:
                print('  维度约束: %d -> %d 组（剪掉 %d）'
                      % (before, len(allc), before - len(allc)), file=sys.stderr)
        if self.shuffle_seed is not None:
            import random
            rnd = random.Random(self.shuffle_seed)
            rnd.shuffle(allc)
        for c in allc:
            yield c

    def corr(self, combo, addr: int) -> dict:
        """由组合推出单条换行缩进版源码 + 自动发现 c_ 符号。"""
        return {}


# --------------------------------------------------------------------------- #
# 比对
# --------------------------------------------------------------------------- #

def halfwords(b: bytes):
    if len(b) % 2:
        b = b + b'\x00'
    return [b[i] | (b[i + 1] << 8) for i in range(0, len(b), 2)]


def similarity(got: bytes, want: bytes) -> tuple:
    """返回 (prefix_bytes, ratio). prefix 越长越接近；ratio 是半字序列相似度。"""
    n = min(len(got), len(want))
    p = 0
    while p < n and got[p] == want[p]:
        p += 1
    g = halfwords(got)
    w = halfwords(want)
    if not g and not w:
        return p, 1.0
    import difflib
    sm = difflib.SequenceMatcher(None, g, w, autojunk=False)
    return p, sm.ratio()


ARM_NOP = b'\xc0\x46'   # "mov r8, r8"：arm-none-eabi-as 对 .text 末尾对齐用的填充
ZERO2 = b'\x00\x00'


def _is_pad(b: bytes, allow_nop: bool) -> bool:
    if not b:
        return True
    if len(b) % 2:
        return False
    for i in range(0, len(b), 2):
        pair = b[i:i + 2]
        if pair == ZERO2:
            continue
        if allow_nop and pair == ARM_NOP:
            continue
        return False
    return True


def is_match(got: bytes, want: bytes, strict: bool) -> bool:
    """逐字节相同即命中。

    一处有原则的放宽：**函数尾部的对齐填充**。
    原始 ROM 用 00 00 补齐到 4 字节边界，而 arm-none-eabi-as 默认用
    c0 46（mov r8,r8）。这只是填充物不同，不是代码不同。因此允许：
      - 两者公共前缀相同，且
      - 剩余部分在 want 侧全为 00，在 got 侧全为 00 或 c0 46，且长度差 <= 2 字节。
    --strict 关闭该放宽（用于交付前的最终确认）。
    """
    if got == want:
        return True
    if strict:
        return False
    n = min(len(got), len(want))
    p = 0
    while p < n and got[p] == want[p]:
        p += 1
    tail_w = want[p:]
    tail_g = got[p:]
    if len(tail_g) > 2 or len(tail_w) > 2:
        return False
    return _is_pad(tail_w, allow_nop=False) and _is_pad(tail_g, allow_nop=True)


def fmt_hex(b: bytes, start: int = 0, n: int = 24) -> str:
    return b[start:start + n].hex(' ')


# --------------------------------------------------------------------------- #
# 搜索
# --------------------------------------------------------------------------- #

_W = None   # 每个 worker 的 Toolchain


def _init_worker(tag_prefix: str, keep: bool, prelude_path: str):
    global _W, PRELUDE_TXT
    PRELUDE_TXT = Path(prelude_path).read_text(encoding='utf-8', errors='replace')
    # 关键：目录名必须在本进程里用**本进程**的 pid 算，不能在父进程算，
    # 否则所有 worker 共用同一个 scratch 目录、互相覆盖 -> 假 MATCH。
    _W = Toolchain('%s%d' % (tag_prefix, os.getpid()), keep)


def _work(job):
    idx, body, addr, want, strict, syms = job
    got, err = _W.compile(body, addr, syms)
    if got is None:
        return (idx, body, None, err, -1, 0.0)
    p, r = similarity(got, want)
    return (idx, body, got, None, p, r)


def verify_hit(body, addr, want, syms, strict) -> tuple:
    """命中后**独立复算一次**：换一个干净目录重新编译再比对。
    这是防"并发踩踏导致假 MATCH"的自检（decSkill §5.5）。"""
    global PRELUDE_TXT
    tc = Toolchain('verify')
    try:
        got, err = tc.compile(body, addr, syms)
        if got is None:
            return False, None, err
        return is_match(got, want, strict), got, err
    finally:
        tc.cleanup()


def build_jobs(tmpl: Template, addr: int, want: bytes, strict: bool,
               limit: int | None):
    seen = set()
    n = 0
    for idx, combo in enumerate(tmpl.combos()):
        if limit is not None and n >= limit:
            return
        body = tmpl.render(combo)
        h = hashlib.sha1(body.encode('utf-8', 'replace')).hexdigest()
        if h in seen:
            continue
        seen.add(h)
        n += 1
        yield (n, body, addr, want, strict, tmpl.syms)


def search(args):
    global PRELUDE_TXT

    addr = int(args.addr, 0)
    size = int(args.size, 0)
    end = int(args.end, 0) if args.end else addr + size
    if args.end and not args.size:
        size = end - addr
    if size <= 0:
        raise SystemExit('需要 --size 或 --end')

    rom = load_rom()
    off = addr - BASE
    if off < 0 or off + size > len(rom):
        raise SystemExit('地址越界: 0x%08X' % addr)
    want = rom[off:off + size]

    tmpl = Template(Path(args.tmpl).read_text(encoding='utf-8', errors='replace'),
                    shuffle_seed=args.shuffle)
    for kv in (args.set or []):
        if '=' not in kv:
            raise SystemExit('--set needs NAME=VALUE, got %r' % kv)
        k, v = kv.split('=', 1)
        tmpl.override(k, v.replace('\\n', '\n'))
        print('set       : %s = %s' % (k, v))

    # 自动把 func_XXXXXXXX 解析成 --defsym，支持含 bl 的函数
    tmpl.syms = tmpl.auto_syms(addr)
    if tmpl.syms:
        print('defsym    : %s' % ', '.join('%s=0x%08X' % kv
                                           for kv in sorted(tmpl.syms.items())))

    cache = AUTO / 'work' / 'prelude.i'
    global PRELUDE_TXT
    PRELUDE_TXT = get_prelude(cache)

    print('== search ==')
    print('addr      : 0x%08X  size 0x%X (%d bytes)' % (addr, size, size))
    print('template  : %s' % args.tmpl)
    print('dims      : %s' % ', '.join('%s(%d)' % (d, len(tmpl.dims[d]))
                                       for d in tmpl.used))
    print('space     : %d raw combos' % tmpl.total)
    print('want      : %s' % fmt_hex(want))
    print()

    if args.dry_run:
        for i, combo in enumerate(tmpl.combos()):
            if i >= args.show:
                print('... (%d total)' % tmpl.total)
                break
            print('%4d  %s' % (i + 1,
                               '  '.join('%s=%s' % (k, v.replace('\n', '\\n'))
                                         for k, v in combo)))
        return 0

    jobs = build_jobs(tmpl, addr, want, args.strict, args.limit)

    t0 = time.time()
    best = []          # (prefix, ratio, idx, body, got, err)
    tried = 0
    hit = None
    compile_errors = 0

    if args.serial or args.jobs <= 1:
        _init_worker('serial', args.keep, str(cache))
        it = map(_work, jobs)
        pool = None
    else:
        import multiprocessing as mp
        ctx = mp.get_context('spawn')
        pool = ctx.Pool(args.jobs, initializer=_init_worker,
                        initargs=('w', args.keep, str(cache)))
        it = pool.imap_unordered(_work, jobs, chunksize=args.chunksize)

    try:
        for res in it:
            idx, body, got, err, p, r = res
            tried += 1
            if got is None:
                compile_errors += 1
                if args.verbose:
                    print('[%d] COMPILE-FAIL %s' % (idx, (err or '')[:200]))
                continue
            if is_match(got, want, args.strict) and not args.no_stop:
                ok, vgot, verr = verify_hit(body, addr, want, tmpl.syms,
                                            args.strict)
                if not ok:
                    print('[%d] REJECTED: match not reproducible '
                          '(possible scratch collision) %s'
                          % (idx, (verr or '')[:200]))
                    best.append((p, r, idx, body, got, None))
                    continue
                hit = (idx, body, vgot or got)
                print('*** MATCH  candidate #%d  (%.2fs, %d tried) ***'
                      % (idx, time.time() - t0, tried))
                break
            best.append((p, r, idx, body, got, None))
            best.sort(key=lambda x: (-x[0], -x[1]))
            del best[args.top:]
            if args.verbose:
                print('[%d] DIFF first=+0x%X ratio=%.3f len=%d/%d'
                      % (idx, p, r, len(got), len(want)))
    finally:
        if pool is not None:
            pool.terminate()
            pool.join()

    dt = time.time() - t0
    if hit:
        idx, body, got = hit
        out = Path(args.out) if args.out else (AUTO / ('hit_%08X.cc' % addr))
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text('#include "prelude.h"\n\n' + body + '\n', encoding='utf-8')
        print()
        print(body)
        print()
        print('saved: %s' % out)
        summary = dict(addr='0x%08X' % addr, size=size, matched=True,
                       tried=tried, compile_errors=compile_errors,
                       space=tmpl.total, seconds=round(dt, 3),
                       candidate=idx, out=str(out),
                       source=body)
        _emit(summary, args)
        return 0

    # 未命中
    print()
    print('NO MATCH   tried=%d  compile_errors=%d  %.2fs'
          % (tried, compile_errors, dt))
    print()
    for rank, (p, r, idx, body, got, _e) in enumerate(best, 1):
        print('--- closest #%d : candidate %d  prefix=0x%X/%d  ratio=%.3f'
              % (rank, idx, p, size, r))
        if got is not None:
            print('    want: %s' % fmt_hex(want, max(0, p - 4)))
            print('    got : %s' % fmt_hex(got, max(0, p - 4)))
            print('    first difference at +0x%X (addr 0x%08X)'
                  % (p, addr + p))
            print('    len want=%d got=%d' % (len(want), len(got)))
        f = Path(args.out).parent / ('cand_%08X_%d.cc' % (addr, rank)) \
            if args.out else AUTO / ('cand_%08X_%d.cc' % (addr, rank))
        f.parent.mkdir(parents=True, exist_ok=True)
        f.write_text('#include "prelude.h"\n\n' + body + '\n', encoding='utf-8')
        print('    src : %s' % f)
        print()
    summary = dict(addr='0x%08X' % addr, size=size, matched=False,
                   tried=tried, compile_errors=compile_errors,
                   space=tmpl.total, seconds=round(dt, 3),
                   closest=[dict(candidate=b[2], prefix_hex=b[0], ratio=round(b[1], 4),
                                 source=b[3]) for b in best])
    _emit(summary, args)
    return 2


def _emit(summary, args):
    if args.json:
        Path(args.json).write_text(json.dumps(summary, indent=2, ensure_ascii=False),
                                   encoding='utf-8')
        print('json: %s' % args.json)


# --------------------------------------------------------------------------- #
# CLI
# --------------------------------------------------------------------------- #

def main(argv=None):
    try:
        sys.stdout.reconfigure(encoding='utf-8', errors='replace')
        sys.stderr.reconfigure(encoding='utf-8', errors='replace')
    except Exception:
        pass
    ap = argparse.ArgumentParser(
        prog='search.py', add_help=True,
        formatter_class=argparse.RawDescriptionHelpFormatter,
        description='源码形状自动搜索器：穷举 `//!` 维度组合，编译并与 ROM 逐字节比对，命中即停。',
        epilog='''\
模板示例
--------
    //! ret = u32 | bool
    struct S { u8 pad[4]; u16 unk_04; };
    EC {{ret}} func_08025890(S * self)
    {
        i32 v = self->unk_04;
        if (v <= 8) return 1;
        return 0;
    }

常用
----
    python search.py --list-dims
    python search.py --addr 0x08025890 --size 0x14 --tmpl t/0890.tmpl --dry-run
    python search.py --addr 0x08025890 --size 0x14 --tmpl t/0890.tmpl -j 8
''')
    ap.add_argument('--addr', help='目标函数地址，如 0x08025890')
    ap.add_argument('--size', help='函数字节数（或与 --end 二选一）')
    ap.add_argument('--end', help='目标函数结束地址（不含）')
    ap.add_argument('--tmpl', help='骨架模板文件')
    ap.add_argument('-j', '--jobs', type=int, default=os.cpu_count() or 4,
                    help='并行进程数 (默认 CPU 数)')
    ap.add_argument('--serial', action='store_true', help='强制单进程')
    ap.add_argument('--limit', type=int, default=None, help='最多尝试多少个组合')
    ap.add_argument('--top', type=int, default=3, help='未命中时报告最接近的 N 个')
    ap.add_argument('--chunksize', type=int, default=1)
    ap.add_argument('--dry-run', action='store_true', help='只展开组合，不编译')
    ap.add_argument('--show', type=int, default=20, help='--dry-run 显示前 N 个')
    ap.add_argument('--strict', action='store_true',
                    help='不做"尾部零填充"放宽')
    ap.add_argument('--shuffle', type=int, default=None, metavar='SEED',
                    help='打乱枚举顺序（给定随机种子）。不洗牌时按选项书写顺序，'
                         '"最可能优先"。洗牌用于诚实测量期望尝试次数。')
    ap.add_argument('--set', action='append', metavar='NAME=VALUE',
                    help='把某个维度钉成单一取值（可重复）。')
    ap.add_argument('--no-stop', action='store_true',
                    help='命中后继续跑完整个空间（用于测量穷举成本）。')
    ap.add_argument('--json', help='把结果摘要写成 JSON')
    ap.add_argument('--out', help='命中/候选源码输出路径前缀')
    ap.add_argument('--keep', action='store_true', help='保留中间 .i/.s/.o 文件')
    ap.add_argument('-v', '--verbose', action='store_true')
    ap.add_argument('--list-dims', action='store_true', help='列出内置维度库')

    args = ap.parse_args(argv)
    if args.list_dims:
        for k, v in DIM_LIB.items():
            print('%-14s %s' % (k, ' | '.join(v)))
        return 0
    for req in ('addr', 'tmpl'):
        if not getattr(args, req):
            ap.error('缺少 --%s' % req)
    if not args.size and not args.end:
        ap.error('需要 --size 或 --end')
    return search(args)


if __name__ == '__main__':
    sys.exit(main())
