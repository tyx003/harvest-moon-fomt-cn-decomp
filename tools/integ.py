"""integ.py -- 整合预检

解决的问题：候选在**自己的 TU** 里逐字节 MATCH，但合并进 code_entities.cc 后
可能编译失败（声明冲突）或 ROM 不一致（类型变了导致寄存器分配变化）。

两种模式：
  --check   文本级快速检查：候选里的声明是否与 code_entities.cc 既有声明一致、
            有没有重复定义文件里已有的结构体。**秒级，子代理交付前必跑**
  --verify  真整合：把候选拼进 code_entities.cc 的临时副本，编译整个 TU，
            逐字节比对。**十几秒，合并前由主线跑**

用法：
  python integ.py --check  --cand dir/           # 或单个文件
  python integ.py --verify --addr 0x08021450 --cand f.cc
"""
import argparse
import workdir
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(r'D:\Gba')
SRC = ROOT / 'src' / 'code_entities.cc'
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000

CPP = 'cpp'
CC1PLUS = str(ROOT / 'vendor' / 'agbcc' / 'bin' / 'agbcp.exe')
AS = 'arm-none-eabi-as'
OBJCOPY = 'arm-none-eabi-objudge'  # placeholder, fixed below
OBJCOPY = 'arm-none-eabi-objcopy'
NM = 'arm-none-eabi-nm'

INCFLAGS = ['-I', str(ROOT / 'vendor' / 'agbcc' / 'include'),
            '-I', str(ROOT / 'vendor' / 'libagbc++'),
            '-I', str(ROOT / 'vendor' / 'libsix' / 'include')]
CPPFLAGS = INCFLAGS + ['-iquote', str(ROOT), '-iquote', str(ROOT / 'include'),
                       '-Wno-trigraphs', '-fno-exceptions']
CXXFLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks',
            '-g', '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-Werror',
            '-O2', '-fhex-asm']

# 只匹配**单行**的 `EC ... ;` 声明；不能跨行，否则会把多行函数定义误判成声明
DECL = re.compile(r'^\s*EC[^\n;{]*\([^\n;]*\)\s*;\s*$', re.M)
DECL_NAME = re.compile(r'\b(\w+)\s*\(')
STRUCT = re.compile(r'^\s*struct\s+(\w+)\s*[:{]', re.M)


def strip_includes(text):
    out = [l for l in text.splitlines() if not re.match(r'^\s*#include\b', l)]
    while out and not out[0].strip():
        out.pop(0)
    return '\n'.join(out).rstrip() + '\n'


def _norm(s: str) -> str:
    return re.sub(r'\s+', ' ', s).strip()


def check(cand: Path, src_text: str) -> list:
    """返回问题列表（空 = 可整合）。"""
    t = strip_includes(cand.read_text(encoding='utf-8', errors='replace'))
    problems = []

    # 1) 声明冲突：候选里的 `EC ...;` 声明，若文件里已有同名声明但签名不同 -> 冲突
    existing = {}
    for m in DECL.finditer(src_text):
        nm = DECL_NAME.search(m.group(0))
        if nm:
            existing.setdefault(nm.group(1), set()).add(_norm(m.group(0)))
    for m in DECL.finditer(t):
        nm = DECL_NAME.search(m.group(0))
        if not nm:
            continue
        name, decl = nm.group(1), _norm(m.group(0))
        if name in existing and decl not in existing[name]:
            problems.append('声明冲突 %s：候选 `%s` — 文件里 `%s`'
                            % (name, decl[:90], list(existing[name])[0][:90]))

    # 2) 重复定义：候选里定义的 struct 若文件里已有 -> redefinition
    have = set(STRUCT.findall(src_text))
    for s in STRUCT.findall(t):
        if s in have:
            problems.append('WARN 重复定义 struct %s（文件里别处已有，确认插入点是否在其之前）' % s)

    return problems


FUNC_RE = re.compile(r'^EC\s+[^;{]*?\b(func_[0-9A-Fa-f]{8})\s*\(', re.M)


def _splice(lines, name, body):
    """把 name 对应的 asm 块替换成 body。返回 (新 lines, 错误)。"""
    idx = None
    for i, l in enumerate(lines):
        if re.search(r'\.globl\s+%s\b' % re.escape(name), l):
            idx = i
            break
    if idx is None:
        return lines, '找不到 %s 的 asm 块' % name
    start = None
    for i in range(idx, -1, -1):
        if re.match(r'^\s*asm\(', lines[i]):
            start = i
            break
    if start is None:
        return lines, '%s 没有外层 asm(' % name
    end = None
    for i in range(start, len(lines)):
        if re.search(r'\);\s*$', lines[i]):
            end = i
            break
    if end is None:
        return lines, '%s 的 asm 块没有结束' % name
    block = ''.join(lines[start:end + 1])
    globls = re.findall(r'\.globl\s+(\w+)', block)
    if globls != [name]:
        return lines, '%s 的块里定义了 %s' % (name, globls)
    return lines[:start] + [body if body.endswith('\n') else body + '\n'] + lines[end + 1:], None


def verify(dirpath: Path) -> int:
    """把目录下所有候选拼进真实 TU 的临时副本，一次编译，逐个比对。"""
    import shutil as _sh
    import tempfile as _tf

    cands = []
    for f in sorted(dirpath.glob('*.cc')):
        raw = f.read_text(encoding='utf-8', errors='replace')
        m = FUNC_RE.search(raw)
        stem = re.match(r'^f_([0-9A-Fa-f]{8})$', f.stem)
        name = ('func_' + stem.group(1).upper().rjust(8, '0')) if stem else (m.group(1) if m else None)
        if not name:
            print('  跳过 %s（找不到函数名）' % f.name)
            continue
        cands.append((name, int(name.split('_')[1], 16), strip_includes(raw)))

    if not cands:
        print('没有候选')
        return 2

    # ROM 侧每个函数的真实长度（hmcn.elf 里「下一个符号 - 本符号」）
    rom_size = {}
    _nm = subprocess.run([NM, '-n', str(RECON / 'hmcn.elf')], capture_output=True,
                         text=True, errors='replace', encoding='utf-8').stdout
    _syms = []
    for _l in _nm.splitlines():
        _q = _l.split()
        if len(_q) == 3 and _q[1] in 'Tt':
            try:
                _syms.append((int(_q[0], 16), _q[2]))
            except ValueError:
                pass
    _syms.sort()
    for _i, (_a, _n) in enumerate(_syms):
        _nx = _syms[_i + 1][0] if _i + 1 < len(_syms) else _a
        rom_size[_n] = max(0, _nx - _a)

    lines = SRC.read_text(encoding='utf-8').splitlines(keepends=True)
    merged_ok = []
    for name, addr, body in cands:
        lines, err = _splice(lines, name, body)
        if err:
            print('  [FAIL] %-16s %s' % (name, err))
        else:
            merged_ok.append((name, addr))

    out = workdir.mkwork('integ_')
    try:
        f = out / 'merged.cc'
        f.write_text(''.join(lines), encoding='utf-8')
        i, s, o = out / 'm.i', out / 'm.s', out / 'm.o'
        r = subprocess.run([CPP, *CPPFLAGS, str(f)], capture_output=True,
                           text=True, errors='replace', encoding='utf-8')
        if r.returncode:
            print('cpp 失败: ' + (r.stderr or '')[:1200]); return 1
        i.write_text(r.stdout, encoding='utf-8', errors='replace')
        r = subprocess.run([CC1PLUS, *CXXFLAGS, '-o', str(s), str(i)],
                           capture_output=True, text=True, errors='replace', encoding='utf-8')
        if r.returncode:
            print('编译失败:\n' + (r.stderr or r.stdout)[:2000]); return 1
        bash = 'C:/msys64/usr/bin/bash.exe'
        if not Path(bash).exists():
            bash = 'bash'
        subprocess.run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(),
                        s.as_posix()], capture_output=True)
        r = subprocess.run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s), '-o', str(o)],
                           capture_output=True, text=True, errors='replace', encoding='utf-8')
        if r.returncode:
            print('汇编失败:\n' + (r.stderr or '')[:1200]); return 1
        subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', str(o),
                        str(out / 'm.bin')], capture_output=True)
        blob = (out / 'm.bin').read_bytes()

        # 重定位：objdump -r 给出「偏移 类型 符号」，按函数名归组
        rel_out = subprocess.run(['arm-none-eabi-objdump', '-r', '-j', '.text', str(o)],
                                 capture_output=True, text=True, errors='replace',
                                 encoding='utf-8').stdout
        rel_all = []
        for line in rel_out.splitlines():
            m2 = re.match(r'^([0-9a-f]{8})\s+\S+\s+(\S+)', line.strip())
            if m2:
                rel_all.append((int(m2.group(1), 16), m2.group(2)))
        nm = subprocess.run([NM, '-n', str(o)], capture_output=True, text=True,
                            errors='replace', encoding='utf-8').stdout
        syms = []
        for line in nm.splitlines():
            q = line.split()
            if len(q) == 3 and q[1] in 'Tt':
                try:
                    syms.append((int(q[0], 16), q[2]))
                except ValueError:
                    pass
        syms.sort()
        pos = {n: k for k, (a, n) in enumerate(syms)}
        rela = {}
        for k2, (a2, n2) in enumerate(syms):
            end2 = syms[k2 + 1][0] if k2 + 1 < len(syms) else 0x7FFFFFFF
            rela[n2] = [r for (r, _s) in rel_all if a2 <= r < end2]
        rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()

        bad = 0
        for name, addr in merged_ok:
            k = pos.get(name)
            if k is None:
                print('  [FAIL] %-16s 对象里没有该符号' % name); bad += 1; continue
            off = syms[k][0]
            nxt = syms[k + 1][0] if k + 1 < len(syms) else len(blob)
            size = nxt - off
            # 盲区检测：_splice 整块替换 asm(...)，若块尾粘着冻结的 .byte 函数，
            # 会被一起删掉 -> 对象里下一个符号前移 -> 比对区间自动缩短却仍报 OK。
            # 判据：对象侧长度 < ROM 侧该函数的真实长度。
            expect = rom_size.get(name)
            if expect and size < expect:
                bad += 1
                print('  [FAIL] %-16s 比对区间 %d < ROM 侧 %d —— 块尾的冻结字节被删了'
                      % (name, size, expect))
                continue
            want = rom[addr - BASE: addr - BASE + size]
            got = blob[off:off + size]
            # 未链接时 bl 是重定位占位符，把两侧的 bl 指令整条掩掉再比。
            # 掩掉的部分不影响本工具的主用途（抓类型变化引起的 codegen 差异）；
            # bl 目标对不对由 make compare 最终裁决。
            w2, g2, masked = _mask_bl(want, addr), _mask_bl(got, addr), 0
            # 数据重定位（字面池里的符号地址）在未链接时也是 0，同样要掩掉
            rel_off = [r - off for r in rela.get(name, []) if r >= off]
            w2 = _mask_relocs(w2, rel_off)
            g2 = _mask_relocs(g2, rel_off)
            masked = sum(1 for i in range(0, min(len(w2), len(g2)) - 1, 2) if w2[i:i+2] != want[i:i+2])
            if w2 == g2:
                note = '（掩掉 %d 处 bl）' % (masked // 2) if masked else ''
                print('  [OK]   %-16s %d 字节一致%s' % (name, size, note))
            else:
                bad += 1
                d = next((x for x in range(min(len(w2), len(g2))) if w2[x] != g2[x]), 0)
                print('  [FAIL] %-16s 首差 +0x%X (0x%08X) want=%s got=%s'
                      % (name, d, addr + d, want[d:d + 6].hex(' '), got[d:d + 6].hex(' ')))
        print('\n%d/%d 通过整合验证' % (len(merged_ok) - bad, len(merged_ok)))
        return 0 if bad == 0 else 1
    finally:
        _sh.rmtree(out, ignore_errors=True)



def _mask_bl(buf, addr):
    """把 bl/blx（32 位 Thumb）整条置零，未链接时它们是重定位占位符。"""
    b = bytearray(buf)
    zero = bytes(4)
    i = 0
    while i + 3 < len(b):
        h1 = b[i] | (b[i + 1] << 8)
        h2 = b[i + 2] | (b[i + 3] << 8)
        if (h1 & 0xF800) == 0xF000 and (h2 & 0xD000) in (0xD000, 0xC000, 0xE000):
            b[i:i + 4] = zero
            i += 4
        else:
            i += 2
    return bytes(b)



def _mask_relocs(buf, offs):
    """把重定位覆盖的 4 字节置零（未链接时它们是 0）。"""
    b = bytearray(buf)
    zero = bytes(4)
    for r in offs:
        if r + 4 <= len(b):
            b[r:r + 4] = zero
    return bytes(b)

def main():
    ap = argparse.ArgumentParser(description='整合预检')
    ap.add_argument('--check', action='store_true', help='文本级快速检查')
    ap.add_argument('--verify', action='store_true', help='真整合编译比对')
    ap.add_argument('--cand', required=True, help='候选文件或目录')
    ap.add_argument('--addr', help='--verify 时需要')
    args = ap.parse_args()

    p = Path(args.cand)
    files = sorted(p.glob('*.cc')) if p.is_dir() else [p]
    src_text = SRC.read_text(encoding='utf-8', errors='replace')

    if args.check:
        bad = 0
        for f in files:
            probs = check(f, src_text)
            hard = [x for x in probs if not x.startswith('WARN')]
            if hard:
                bad += 1
            print('%s:' % f.name if probs else '%s: OK' % f.name)
            for x in probs:
                print(('[FAIL] ' if not x.startswith('WARN') else '[WARN] ') + x)
        print('\n%d/%d 个候选通过文本预检' % (len(files) - bad, len(files)))
        return 1 if bad else 0

    if args.verify:
        return verify(p if p.is_dir() else p.parent)

    ap.print_help()
    return 2


if __name__ == '__main__':
    sys.exit(main())
