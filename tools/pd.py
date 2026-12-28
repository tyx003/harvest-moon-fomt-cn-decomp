"""pd.py -- pair-disassembly: ROM vs candidate, aligned by shape (registers -> rX).

Usage: python pd.py 0x0802A9C0 cand.cc [--all]
Prints aligned W/G pairs; equal-by-shape lines are collapsed unless --all.
"""
import difflib
import workdir
import importlib.util
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000

spec = importlib.util.spec_from_file_location('shape', str(ROOT / 'analysis' / 'dectools' / 'shape.py'))
shape = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shape)


def norm(t):
    return shape.norm(t)


def norm_regs_only(t):
    """keep immediates, normalise only registers"""
    t = re.sub(r'\b(r\d+|sl|fp|ip)\b', 'rX', t)
    return re.sub(r'\s+', ' ', t).strip()


def main():
    addr = int(sys.argv[1], 16)
    cand = Path(sys.argv[2])
    showall = '--all' in sys.argv

    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()
    # symbol size
    nm = subprocess.run([shape.NM, '-n', str(RECON / 'hmcn.elf')], capture_output=True,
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
    size = syms[k + 1][0] - addr if k + 1 < len(syms) else 0x400

    work = workdir.mkwork('pd_')
    try:
        built, err = shape.build(cand, work)
        if err:
            print(err)
            return 1
        blob, csyms = built
        off = next((a for a, n in csyms if n == name), None)
        if off is None:
            print('候选里没有符号', name)
            return 1
        nxt = min(next((a for a, n in csyms if a > off), len(blob)), off + size + 0x60)
        (work / 'got.bin').write_bytes(blob[off:nxt])
        (work / 'want.bin').write_bytes(rom[addr - BASE: addr - BASE + size])
        wfull = shape.dis(work / 'want.bin', addr, addr)
        gfull = shape.dis(work / 'got.bin', addr, addr)
        w = [norm(t) for _, t in wfull]
        g = [norm(t) for _, t in gfull]
        print('ROM %d 条 (%d bytes)  CAND %d 条 (%d bytes)'
              % (len(w), size, len(g), nxt - off))
        sm = difflib.SequenceMatcher(None, w, g, autojunk=False)
        nd = 0
        for tag, i1, i2, j1, j2 in sm.get_opcodes():
            if tag == 'equal':
                if showall:
                    for d in range(i2 - i1):
                        print('     %-40s | %s' % (wfull[i1 + d][1], gfull[j1 + d][1]))
                continue
            nd += max(i2 - i1, j2 - j1)
            print('=== %s ROM[%d:%d] CAND[%d:%d]' % (tag, i1, i2, j1, j2))
            for d in range(max(i2 - i1, j2 - j1)):
                ww = wfull[i1 + d][1] if i1 + d < i2 else ''
                gg = gfull[j1 + d][1] if j1 + d < j2 else ''
                print('  W %-42s | G %s' % (ww, gg))
        print('SHAPE diff = %d / %d' % (nd, max(len(w), len(g))))
        return 0
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == '__main__':
    sys.exit(main())
