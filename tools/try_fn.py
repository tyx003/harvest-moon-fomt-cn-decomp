# scratch: tight loop for one function -- compile a candidate and byte-compare with the ROM
#
#   python try_fn.py <addr> <candidate-file.cc>
#
# Compiles with the same flags as the real build, assembles, then compares the
# bytes of every defined function against the original ROM at the given address.
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000
OUT = ROOT / 'analysis' / 'out' / 'try'
OUT.mkdir(parents=True, exist_ok=True)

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


def run(cmd, **kw):
    return subprocess.run(cmd, capture_output=True, text=True, errors='replace',
                          encoding='utf-8', **kw)


def main(addr, cand_path, rom_end=None):
    src = Path(cand_path)
    s1 = OUT / 'cand.i'
    s2 = OUT / 'cand.s'
    s3 = OUT / 'cand.o'

    r = run([CPP, *CPPFLAGS, str(src)], )
    if r.returncode:
        print('cpp failed:\n' + r.stderr[:2000]); return 1
    s1.write_text(r.stdout, encoding='utf-8', errors='replace')

    r = run([CC1PLUS, *CXXFLAGS, '-o', str(s2), str(s1)])
    if r.returncode:
        print('agbcp failed:\n' + (r.stderr or r.stdout)[:3000]); return 1

    # msys bash needs POSIX-style paths (backslashes are escapes there).
    # Use the absolute Windows path: a bare "bash" may resolve to WSL's bash.
    bash = 'C:/msys64/usr/bin/bash.exe'
    if not Path(bash).exists():
        bash = 'bash'
    r = run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(), s2.as_posix()])
    if r.returncode:
        print('align failed (rc=%d):\n%s' % (r.returncode, (r.stderr or '')[:1500])); return 1

    r = run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s2), '-o', str(s3)])
    if r.returncode:
        print('as failed:\n' + (r.stderr or '')[:2000]); return 1

    # read bytes of the .text section
    r = run([OBJCOPY, '-O', 'binary', '--only-section=.text', str(s3), str(OUT / 'cand.bin')])
    if r.returncode:
        print('objcopy failed:\n' + (r.stderr or '')[:1500]); return 1
    blob = (OUT / 'cand.bin').read_bytes()

    # function boundaries inside the object
    r = run([NM, '-n', '-S', str(s3)])
    funcs = []
    for line in r.stdout.splitlines():
        p = line.split()
        if len(p) >= 4 and p[3].startswith('func_'):
            funcs.append((p[3], int(p[0], 16), int(p[1], 16)))
    if not funcs:
        print('no func_* symbols in object'); return 1

    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()

    # ROM 侧的真实函数尺寸（含尾部对齐填充）：用 hmcn.elf 的符号表，
    # 取「下一个符号地址 - 本函数地址」。只用候选的 nm 尺寸会在
    # 候选比 ROM 短 2 字节（丢掉对齐填充）时误报 MATCH。
    rom_size = {}
    r = run([NM, '-n', str(RECON / 'hmcn.elf')])
    elf_syms = []
    for line in r.stdout.splitlines():
        q = line.split()
        if len(q) == 3 and q[1] in 'Tt':
            try:
                elf_syms.append((int(q[0], 16), q[2]))
            except ValueError:
                pass
    elf_syms.sort()
    for i, (a, n) in enumerate(elf_syms):
        nxt = elf_syms[i + 1][0] if i + 1 < len(elf_syms) else a
        rom_size[n] = max(0, nxt - a)

    ok = True
    for name, off, size in funcs:
        want_addr = int(name.split('_')[1], 16)
        full = max(size, rom_size.get(name, size))
        want = rom[want_addr - BASE: want_addr - BASE + full]
        got = blob[off:off + full]
        if got == want:
            note = '' if full == size else '（含 %d 字节对齐填充）' % (full - size)
            print('MATCH  %s  %d bytes%s' % (name, size, note))
            continue
        ok = False
        print('DIFF   %s  %d bytes' % (name, size))
        n = min(len(got), len(want))
        i = 0
        while i < n and got[i] == want[i]:
            i += 1
        print('   first difference at +0x%X (addr 0x%08X)' % (i, want_addr + i))
        print('   want: %s' % want[max(0, i - 8):i + 24].hex(' '))
        print('   got : %s' % got[max(0, i - 8):i + 24].hex(' '))
        print('   len  want=%d got=%d' % (len(want), len(got)))

    # also print the disassembly of the candidate for eyeballing
    r = run(['arm-none-eabi-objdump', '-d', '-M', 'force-thumb',
             '--adjust-vma=0x%08X' % min(int(n.split('_')[1], 16) - o for n, o, _ in funcs),
             str(s3)])
    (OUT / 'cand.dis').write_text(r.stdout, encoding='utf-8', errors='replace')
    print('\n(candidate disassembly: %s)' % (OUT / 'cand.dis'))
    return 0 if ok else 2


if __name__ == '__main__':
    sys.exit(main(sys.argv[1], sys.argv[2]))
