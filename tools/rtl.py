"""rtl.py -- compile with -dr and grep the .rtl dump.

Usage: python rtl.py cand.cc [regex]
"""
import importlib.util
import workdir
import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(r'D:\Gba')
spec = importlib.util.spec_from_file_location('shape', str(ROOT / 'analysis' / 'dectools' / 'shape.py'))
shape = importlib.util.module_from_spec(spec)
spec.loader.exec_module(shape)

CC1PLUS = str(ROOT / 'vendor' / 'agbcc' / 'bin' / 'agbcp.exe')
FLAGS = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks',
         '-g', '-mthumb-interwork', '-Wimplicit', '-Wparentheses', '-Werror',
         '-O2', '-fhex-asm']


def main():
    cand = Path(sys.argv[1])
    pat = re.compile(sys.argv[2]) if len(sys.argv) > 2 else None
    work = workdir.mkwork('rtl_')
    try:
        i_, s_ = work / 'c.i', work / 'c.s'
        r = subprocess.run(['cpp', *shape.CPPFLAGS, str(cand)], capture_output=True,
                           text=True, errors='replace', encoding='utf-8')
        i_.write_text(r.stdout, encoding='utf-8', errors='replace')
        r = subprocess.run([CC1PLUS, *FLAGS, '-dr', '-o', str(s_), str(i_)],
                           capture_output=True, text=True, errors='replace', encoding='utf-8')
        if r.returncode:
            print('compile failed\n' + (r.stderr or r.stdout)[:1500])
            return 1
        dump = work / 'c.i.rtl'
        txt = dump.read_text(encoding='utf-8', errors='replace')
        # only last pass
        parts = txt.split('\n\n\n')
        seg = parts[-1]
        print('--- %d passes, showing last (%d chars)' % (len(parts), len(seg)))
        if pat is None:
            print(seg[:20000])
        else:
            lines = seg.splitlines()
            for i, ln in enumerate(lines):
                if pat.search(ln):
                    lo = max(0, i - 3)
                    hi = min(len(lines), i + 4)
                    print('@%d:' % i)
                    for k in range(lo, hi):
                        print('   ' + lines[k])
        return 0
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == '__main__':
    sys.exit(main())
