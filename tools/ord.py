"""regalloc oracle: compile a candidate with -dg -dr, then print the global-alloc
order (pri desc) with source-line identification of each pseudo.

usage: ord.py <addr-hex> <cand.cc>
"""
import re
import workdir
import subprocess
import sys
import tempfile
import shutil
from collections import defaultdict
from pathlib import Path

ROOT = Path(r'D:\Gba')
RECON = ROOT / 'recon' / 'fomt_cn'
BASE = 0x08000000
CPP = r'C:/msys64/ucrt64/bin/cpp.exe'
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


def run(cmd):
    return subprocess.run(cmd, capture_output=True, text=True, errors='replace',
                          encoding='utf-8')


def main():
    addr = int(sys.argv[1], 16)
    cand = Path(sys.argv[2])
    work = workdir.mkwork('ord_')
    try:
        i_ = work / 'c.i'
        r = run([CPP, *CPPFLAGS, str(cand), '-o', str(i_)])
        if r.returncode:
            print('cpp fail', r.stderr[:600]); return 1
        s_ = work / 'c.s'
        r = run([CC1PLUS, *CXXFLAGS, '-dg', '-dr', '-o', str(s_), str(i_)])
        if r.returncode:
            print('cc fail', (r.stderr or r.stdout)[:900]); return 1
        greg = Path(str(i_) + '.greg')
        rtl = Path(str(i_) + '.rtl')
        if not greg.exists():
            print('no greg'); return 1
        g = greg.read_text(encoding='utf-8', errors='replace')
        src = cand.read_text(encoding='utf-8', errors='replace').splitlines()
        # to-allocate list
        m = re.search(r';; (\d+) regs to allocate: ([\d ]+)', g)
        tgt = set(int(x) for x in m.group(2).split()) if m else set()
        # conflicts per allocno
        conf = {}
        for mm in re.finditer(r';; (\d+) conflicts: ([\d ]+)', g):
            conf[int(mm.group(1))] = [int(x) for x in mm.group(2).split()]
        rows = []
        for ln in g.splitlines():
            mm = re.match(r'Register (\d+), refs = (\d+), live_length = (\d+), size = (\d+)', ln)
            if mm:
                rows.append(tuple(int(x) for x in mm.groups()))
        # source lines per pseudo
        occ = defaultdict(set)
        if rtl.exists():
            txt = rtl.read_text(encoding='utf-8', errors='replace')
            k = txt.find(';; Function ')
            # last function section
            parts = txt.split(';; Function ')
            body = ''
            for pp in parts[1:]:
                if 'func_%08X' % addr in pp.splitlines()[0]:
                    body = pp
            cur = None
            for ln in body.splitlines():
                mm = re.search(r'\(note \d+ \d+ \d+ \("[^"]*"\) (\d+)\)', ln)
                if mm:
                    cur = int(mm.group(1)); continue
                for mm in re.finditer(r'\(reg(?:/[a-z]+)?(?::[A-Za-z]+)?(?::[A-Za-z]+)? (\d+)\)', ln):
                    if cur:
                        occ[int(mm.group(1))].add(cur)
        import math
        def pri(refs, live):
            fl = int(math.floor(math.log(refs, 2))) if refs > 1 else 0
            return fl * refs / live * 10000
        print('%-4s %4s %5s %5s %8s  %s' % ('#', 'reg', 'refs', 'live', 'pri', 'src'))
        for i, (r, refs, live, size) in enumerate(rows):
            mark = ' *' if r in tgt else '  '
            ls = sorted(occ.get(r, []))
            desc = ''
            if ls:
                desc = ', '.join('%d:%s' % (l, src[l - 1].strip()[:42]) for l in ls[:4])
            c = conf.get(r)
            chard = ''
            if c:
                hard = [x for x in c if x < 17]
                chard = 'H' + ','.join(map(str, hard))
            print('%-4d %4d %5d %5d %8.0f%s %s %s' % (i, r, refs, live, pri(refs, live), mark, desc, chard))
        return 0
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == '__main__':
    sys.exit(main())
