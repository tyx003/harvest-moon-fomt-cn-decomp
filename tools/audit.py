"""audit.py -- 复核「源码空间外无解」的归档结论

判据（对应 decSkill §8 的新前置条件）：
  只有**指令条数相同、且每条助记符都相同、仅操作数（含寄存器）不同**，
  才算"纯寄存器分配问题"，才能归档。
  只要出现条数差异或助记符差异，就说明**还有形状问题**，应当重开。

用法：
  python audit.py                     # 跑内置的归档清单
  python audit.py --addr 0x0802BCC0 --cand path.cc
"""
import argparse
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000
WORK = ROOT / 'analysis' / 'out' / 'audit'
WORK.mkdir(parents=True, exist_ok=True)

sys.path.insert(0, str(ROOT / 'analysis'))
from hm.arm import decode_thumb  # noqa: E402

CPP = 'cpp'
CC1PLUS = str(ROOT / 'vendor' / 'agbcc' / 'bin' / 'agbcp.exe')
AS = 'arm-none-eabi-as'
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

ARCHIVE = [
    ('0x080258A4', 'out/auto/cand_080258A4_1.cc', 'RTL ldrb/ldrh 模式选择'),
    ('0x0802BCC0', 'out/auto/cand_0802BCC0_1.cc', '纯寄存器轮换'),
    ('0x08021450', 'out/try/f1/clean/f_08021450.cc', 'merge 处 phi 落 r1'),
    ('0x08025BCC', 'out/try/f3/clean/f_08025BCC.cc', '0 常量与判别值抢 r3'),
    ('0x0802D67C', 'out/try/f3/clean/f_0802D67C.cc', 'b(arg+8) 落 r6'),
    ('0x08025028', 'out/try/f4/clean/f_08025028.cc', '两个共享常量'),
    ('0x0802AB14', 'out/try/g2/nomatch/f_0802AB14.cc', 'method 指针想留 r1'),
    ('0x0802A9C0', 'out/try/g2/nomatch/f_0802A9C0.cc', '两个 u32 形参留 r5/r6'),
]


class Shim:
    def __init__(self, data):
        self.data = data

    def has(self, a, n):
        return 0 <= a and a + n <= len(self.data)

    def bytes_at(self, a, n):
        return self.data[a:a + n]

    def u16(self, a):
        return self.data[a] | (self.data[a + 1] << 8)


def decode(buf):
    sh = Shim(buf)
    out, i = [], 0
    while i + 1 < len(buf):
        try:
            size, text = decode_thumb(sh, i)
        except Exception:
            break
        out.append(text)
        i += size
    return out


def mnem(ins):
    return ins.split(None, 1)[0] if ins else ''


def build(cand, addr, tag):
    d = WORK / tag
    d.mkdir(parents=True, exist_ok=True)
    i_, s_, o_ = d / 'c.i', d / 'c.s', d / 'c.o'
    r = subprocess.run([CPP, *CPPFLAGS, str(cand)], capture_output=True, text=True,
                       errors='replace', encoding='utf-8')
    if r.returncode:
        return None
    i_.write_text(r.stdout, encoding='utf-8', errors='replace')
    r = subprocess.run([CC1PLUS, *CXXFLAGS, '-o', str(s_), str(i_)], capture_output=True,
                       text=True, errors='replace', encoding='utf-8')
    if r.returncode:
        return None
    bash = 'C:/msys64/usr/bin/bash.exe'
    if not Path(bash).exists():
        bash = 'bash'
    subprocess.run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(),
                    s_.as_posix()], capture_output=True)
    r = subprocess.run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s_), '-o', str(o_)],
                       capture_output=True, text=True, errors='replace', encoding='utf-8')
    if r.returncode:
        return None
    subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', str(o_),
                    str(d / 'c.bin')], capture_output=True)
    blob = (d / 'c.bin').read_bytes()
    nm = subprocess.run([NM, '-n', str(o_)], capture_output=True, text=True,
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
    name = 'func_%08X' % addr
    off = next((a for a, n in syms if n == name), None)
    if off is None:
        return None
    nxt = next((a for a, n in syms if a > off), len(blob))
    return blob[off:nxt]


def rom_size(addr):
    nm = subprocess.run([NM, '-n', str(RECON / 'hmcn.elf')], capture_output=True,
                        text=True, errors='replace', encoding='utf-8').stdout
    syms = []
    for line in nm.splitlines():
        q = line.split()
        if len(q) == 3 and q[1] in 'Tt':
            try:
                syms.append((int(q[0], 16), q[2]))
            except ValueError:
                pass
    syms.sort()
    name = 'func_%08X' % addr
    k = next((i for i, (a, n) in enumerate(syms) if n == name), None)
    if k is None:
        return 0
    nxt = syms[k + 1][0] if k + 1 < len(syms) else syms[k][0]
    return nxt - addr


def audit(addr, cand_rel, note, rom):
    cand = ROOT / 'analysis' / cand_rel
    print('=== 0x%08X  %s' % (addr, note))
    if not cand.exists():
        print('   候选不存在:', cand_rel); return None
    want_n = rom_size(addr)
    want = decode(rom[addr - BASE: addr - BASE + want_n])
    got_buf = build(cand, addr, 'a_%X' % addr)
    if got_buf is None:
        print('   编译失败'); return None
    got = decode(got_buf)
    if len(got) > 2000:
        print('   [跳过] 候选里的指令数 %d 异常大 —— 这是**钉桩版**（.org 把 .text 撑大了），'
              '不能用来判断形状' % len(got))
        return None
    nm_w = [mnem(x) for x in want]
    nm_g = [mnem(x) for x in got]
    same_cnt = len(nm_w) == len(nm_g)
    diff_mnem = [k for k in range(min(len(nm_w), len(nm_g))) if nm_w[k] != nm_g[k]]
    # 操作数差异（仅当助记符相同）
    diff_oper = 0
    for k in range(min(len(want), len(got))):
        if nm_w[k] == nm_g[k] and want[k] != got[k]:
            diff_oper += 1
    full = sum(1 for k in range(min(len(want), len(got))) if want[k] == got[k])
    print('   ROM %d 条 / 候选 %d 条  完全相同的指令 %d 条'
          % (len(want), len(got), full))
    if not same_cnt:
        print('   → **条数不同**：还有形状问题，应重开')
        return 'shape'
    if diff_mnem:
        k = diff_mnem[0]
        pool = (mnem(want[k]) == 'ldr' and '[pc' in want[k]) or \
               (mnem(got[k]) == 'ldr' and '[pc' in got[k])
        tip = ('（首个差异涉及**字面池**：常量是走池还是立即数，通常由寄存器压力决定，'
               '不一定算形状问题）' if pool else '')
        print('   → 助记符差异 %d 处（首个在第 %d 条：ROM=%s 候选=%s）%s'
              % (len(diff_mnem), k + 1, want[k], got[k], tip))
        print('     判为: 形状问题' if not pool else '     判为: 需人工看（可能是字面池）')
        return 'shape'
    print('   → 助记符全同，仅操作数差 %d 处：**纯分配问题**，维持归档' % diff_oper)
    return 'regs'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--addr')
    ap.add_argument('--cand')
    args = ap.parse_args()
    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()

    if args.addr:
        audit(int(args.addr, 0), args.cand, '', rom)
        return 0

    shape, regs = [], []
    for a, c, n in ARCHIVE:
        r = audit(int(a, 0), c, n, rom)
        if r == 'shape':
            shape.append(a)
        elif r == 'regs':
            regs.append(a)
        print()
    print('=' * 60)
    print('维持归档（纯分配）:', len(regs), regs)
    print('应重开（有形状差异）:', len(shape), shape)
    return 0


if __name__ == '__main__':
    sys.exit(main())
