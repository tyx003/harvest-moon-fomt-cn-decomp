"""dg.py -- compile candidate and dump global-alloc internals (-dg).

Usage: python dg.py cand.cc ["funcname"]
Prints, for the target function: each pseudo's n_refs/live_length/size, the
allocno sort order, and the final pseudo->hardreg mapping.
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
    want = sys.argv[2] if len(sys.argv) > 2 else '0802A9C0'
    work = workdir.mkwork('dg_')
    try:
        i_, s_ = work / 'c.i', work / 'c.s'
        r = subprocess.run(['cpp', *shape.CPPFLAGS, str(cand)], capture_output=True,
                           text=True, errors='replace', encoding='utf-8')
        if r.returncode:
            print('cpp failed\n' + r.stderr[:800])
            return 1
        i_.write_text(r.stdout, encoding='utf-8', errors='replace')
        r = subprocess.run([CC1PLUS, *FLAGS, '-dg', '-o', str(s_), str(i_)],
                           capture_output=True, text=True, errors='replace', encoding='utf-8')
        if r.returncode:
            print('compile failed\n' + (r.stderr or r.stdout)[:1500])
            return 1
        dump = work / 'c.i.greg'
        if not dump.exists() or dump.stat().st_size == 0:
            print('no .greg dump produced; files:', [p.name for p in work.iterdir()])
            return 1
        txt = dump.read_text(encoding='utf-8', errors='replace')
        # split per function
        funcs = re.split(r'\n(?=;; Function )', txt)
        for f in funcs:
            head = f.split('\n', 1)[0]
            if want not in head and len(funcs) > 1:
                continue
            print(head)
            keep = False
            for ln in f.splitlines():
                if 'sorted order' in ln:
                    keep = True
                if keep:
                    print(ln)
                elif re.match(r'^Register \d+', ln):
                    print(ln)
            # print register table if present
            m = f.find('Register dispositions')
            if m >= 0:
                print(f[m:m + 2500])
        return 0
    finally:
        shutil.rmtree(work, ignore_errors=True)


if __name__ == '__main__':
    sys.exit(main())
