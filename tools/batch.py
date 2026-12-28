"""batch.py -- compile several candidates, print one line each.

usage: batch.py v01.cc v02.cc ...
"""
import difflib
import workdir
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import importlib.util

spec = importlib.util.spec_from_file_location('tmod', str(Path(__file__).parent / 't.py'))
tmod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(tmod)

ROOT = tmod.ROOT
RECON = tmod.RECON
ADDR = 0x0802AC38
NAME = 'func_0802AC38'


def rom_size_and_bytes():
    nmtxt = subprocess.run([tmod.NM, '-n', str(RECON / 'hmcn.elf')], capture_output=True,
                           text=True, errors='replace', encoding='utf-8').stdout
    syms = []
    for line in nmtxt.splitlines():
        q = line.split()
        if len(q) == 3 and q[1] in 'Tt':
            try:
                syms.append((int(q[0], 16), q[2]))
            except ValueError:
                pass
    syms.sort()
    k = next(i for i, (a, n) in enumerate(syms) if n == NAME)
    size = syms[k + 1][0] - ADDR
    rom = (RECON / 'rom' / 'HMCN_original.gba').read_bytes()
    return size, rom[ADDR - tmod.BASE: ADDR - tmod.BASE + size]


def analyze(cand, want, size):
    work = workdir.mkwork('b_')
    try:
        built, err = tmod.build(cand, work)
        if err:
            return 'BUILDFAIL ' + err.replace('\n', ' ')[:200]
        blob, csyms = built
        ent = next((e for e in csyms if e[2] == NAME), None)
        if ent is None:
            return 'NOSYM'
        off, fsize = ent[0], ent[1]
        got = blob[off:off + fsize] if fsize else blob[off:off + size]
        (work / 'got.bin').write_bytes(got)
        (work / 'want.bin').write_bytes(want)
        w = [tmod.seqnorm(t) for _, _, t in tmod.dis(work / 'want.bin', ADDR)]
        g = [tmod.seqnorm(t) for _, _, t in tmod.dis(work / 'got.bin', ADDR)]
        sm = difflib.SequenceMatcher(None, w, g, autojunk=False)
        nd = sum(max(i2 - i1, j2 - j1) for tag, i1, i2, j1, j2 in sm.get_opcodes()
                 if tag != 'equal')
        w2 = [tmod.shnorm(t) for _, _, t in tmod.dis(work / 'want.bin', ADDR)]
        g2 = [tmod.shnorm(t) for _, _, t in tmod.dis(work / 'got.bin', ADDR)]
        sm2 = difflib.SequenceMatcher(None, w2, g2, autojunk=False)
        nd2 = sum(max(i2 - i1, j2 - j1) for tag, i1, i2, j1, j2 in sm2.get_opcodes()
                  if tag != 'equal')
        # count "movs rX,#0" immediately followed by "cmp rX,#0" (ROM fail block shape)
        ins = [t for _, _, t in tmod.dis(work / 'got.bin', ADDR)]
        pat = 0
        for a, b in zip(ins, ins[1:]):
            m1 = re.match(r'movs (r\d+), #0$', a)
            m2 = re.match(r'cmp (r\d+), #0$', b)
            if m1 and m2 and m1.group(1) == m2.group(1):
                pat += 1
        rpat = 0
        rins = [t for _, _, t in tmod.dis(work / 'want.bin', ADDR)]
        for a, b in zip(rins, rins[1:]):
            m1 = re.match(r'movs (r\d+), #0$', a)
            m2 = re.match(r'cmp (r\d+), #0$', b)
            if m1 and m2 and m1.group(1) == m2.group(1):
                rpat += 1
        match = 'MATCH!' if (got[:size] == want and len(got) >= size) else ''
        n = min(len(got), len(want))
        i = 0
        while i < n and got[i] == want[i]:
            i += 1
        return 'size=%d (%+d) seq=%d shape=%d fail=%d/%d first=+0x%X %s' % (
            len(got), len(got) - size, nd, nd2, pat, rpat, i, match)
    finally:
        shutil.rmtree(work, ignore_errors=True)


def main():
    size, want = rom_size_and_bytes()
    for c in sys.argv[1:]:
        p = Path(c)
        try:
            res = analyze(p, want, size)
        except Exception as e:
            res = 'EXC ' + str(e)[:150]
        print('%-28s %s' % (p.name, res))


if __name__ == '__main__':
    main()
