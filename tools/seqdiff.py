"""sequence-level diff: ROM slice vs candidate, aligned by instruction *sequence*
(not by address). Branch targets are stripped so that pure layout shifts vanish.

usage: seqdiff.py <addr-hex> <cand.cc> [len-hex]
"""
import difflib
import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000
OUT = ROOT / 'analysis' / 'out' / 'try' / 'n1' / 'obj'

CPP = 'cpp'
CC1PLUS = str(ROOT / 'vendor' / 'agbcc' / 'bin' / 'agbcp.exe')
AS = 'arm-none-eabi-as'
OBJCOPY = 'arm-none-eabi-objcopy'
NM = 'arm-none-eabi-nm'
OBJDUMP = 'arm-none-eabi-objdump'

INCFLAGS = ['-I', str(ROOT / 'vendor' / 'agbcc' / 'include'),
            '-I', str(ROOT / 'vendor' / 'libagbc++'),
            '-I', str(ROOT / 'vendor' / 'libsix' / 'include')]
CPPFLAGS = INCFLAGS + ['-iquote', str(ROOT), '-iquote', str(ROOT / 'include'),
                       '-Wno-trigraphs', '-fno-exceptions']
CXXFLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks',
            '-g', '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-Werror',
            '-O2', '-fhex-asm']


def run(cmd):
    return subprocess.run(cmd, capture_output=True, text=True, errors='replace',
                          encoding='utf-8')


def build(cand_path):
    OUT.mkdir(parents=True, exist_ok=True)
    s1, s2, s3 = OUT / 'cand.i', OUT / 'cand.s', OUT / 'cand.o'
    r = run([CPP, *CPPFLAGS, str(cand_path)])
    if r.returncode:
        print('cpp failed:\n' + r.stderr[:2000]); return None
    s1.write_text(r.stdout, encoding='utf-8', errors='replace')
    r = run([CC1PLUS, *CXXFLAGS, '-o', str(s2), str(s1)])
    if r.returncode:
        print('agbcp failed:\n' + (r.stderr or r.stdout)[:3000]); return None
    bash = 'C:/msys64/usr/bin/bash.exe'
    if not Path(bash).exists():
        bash = 'bash'
    r = run([bash, (ROOT / 'vendor' / 'align_sections.sh').as_posix(), s2.as_posix()])
    if r.returncode:
        print('align failed:\n' + (r.stderr or '')[:1500]); return None
    r = run([AS, '-mcpu=arm7tdmi', '-mthumb-interwork', str(s2), '-o', str(s3)])
    if r.returncode:
        print('as failed:\n' + (r.stderr or '')[:2000]); return None
    return s3


def dump(path, vma, length=None):
    cmd = [OBJDUMP, '-D', '-b', 'binary', '-marm', '-Mforce-thumb',
           '--adjust-vma=0x%08X' % vma, str(path)]
    r = run(cmd)
    lines = []
    for ln in r.stdout.splitlines():
        m = re.match(r'^\s*([0-9a-f]+):\s+((?:[0-9a-f]{4}\s+)+)\s*\t?(.*)$', ln)
        if not m:
            continue
        addr = int(m.group(1), 16)
        raw = m.group(2).split()
        text = m.group(3).strip()
        text = re.sub(r'\s+', ' ', text)
        text = re.sub(r'@.*$', '', text).strip()
        # strip branch targets so layout shifts vanish
        text = re.sub(r'\b(b\w*|bl)(\.n|\.w)?\s+0x[0-9a-f]+', r'\1', text)
        text = re.sub(r'\[pc, #-?\d+\]', '[pc]', text)
        lines.append((addr, len(raw) * 2, text))
    return lines


def main():
    addr = int(sys.argv[1], 16)
    cand = Path(sys.argv[2])
    length = int(sys.argv[3], 16) if len(sys.argv) > 3 else None
    obj = build(cand)
    if obj is None:
        return 1
    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()
    if length is None:
        nm = run([NM, '-n', str(RECON / 'hmcn.elf')]).stdout
        syms = []
        for ln in nm.splitlines():
            q = ln.split()
            if len(q) == 3 and q[1] in 'Tt':
                try:
                    syms.append((int(q[0], 16), q[2]))
                except ValueError:
                    pass
        syms.sort()
        nxt = next((a for a, _ in syms if a > addr), addr + 4)
        length = nxt - addr
    want = rom[addr - BASE: addr - BASE + length]
    b = run([OBJCOPY, '-O', 'binary', '--only-section=.text', str(obj), str(OUT / 'cand.bin')])
    if b.returncode:
        print('objcopy failed:\n' + b.stderr[:1500]); return 1
    blob = (OUT / 'cand.bin').read_bytes()
    names = run([NM, '-n', str(obj)]).stdout
    off = 0
    for ln in names.splitlines():
        q = ln.split()
        if len(q) == 3 and q[1] in 'Tt' and q[2].lower() == 'func_%08x' % addr:
            off = int(q[0], 16)
    got = blob[off:off + length]

    (OUT / 'want.bin').write_bytes(want)
    (OUT / 'got.bin').write_bytes(got)
    wl = dump(OUT / 'want.bin', addr)
    gl = dump(OUT / 'got.bin', addr)

    w = ['%s' % t for _, _, t in wl]
    g = ['%s' % t for _, _, t in gl]
    print('ROM %d instructions, CAND %d instructions' % (len(w), len(g)))
    sm = difflib.SequenceMatcher(None, w, g, autojunk=False)
    nd = 0
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == 'equal':
            continue
        nd += max(i2 - i1, j2 - j1)
        print('--- %s  ROM[%d:%d]  CAND[%d:%d]' % (tag, i1, i2, j1, j2))
        for k in range(i1, i2):
            print('  W %-32s  @0x%08X' % (w[k], wl[k][0]))
        for k in range(j1, j2):
            print('  G %-32s  @0x%08X' % (g[k], gl[k][0]))
    print('\ntotal %d differing instructions (ratio %.3f)' % (nd, sm.ratio()))
    return 0


if __name__ == '__main__':
    sys.exit(main())
