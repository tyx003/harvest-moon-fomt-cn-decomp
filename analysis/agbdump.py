"""Compile src/code_entities.cc with extra agbcp flags (e.g. -dg / -df) for RTL inspection.

Usage: python analysis/agbdump.py [-dg|-df|...]   -> writes recon/fomt_cn/build/src/code_entities.s
       and prints the path of the .greg/.flow dump files.
"""
import os
import subprocess
import sys

ROOT = 'D:/Gba'
RECON = ROOT + '/recon/fomt_cn'
STAN = ROOT + '/ref/fomt'
BUILD = RECON + '/build/src'
CPP = 'C:/msys64/ucrt64/bin/cpp.exe'
agb = sys.argv[1:] or ['-dg']


def run(cmd, **kw):
    r = subprocess.run(cmd, capture_output=True, text=True, **kw)
    if r.returncode != 0:
        print(r.stdout[-3000:])
        print(r.stderr[-3000:])
        raise SystemExit('failed: %s' % ' '.join(cmd))
    return r


inc = ['-I', STAN + '/tools/agbcc/include', '-I', STAN + '/tools/libagbc++',
       '-I', STAN + '/tools/libsix/include', '-iquote', ROOT, '-iquote', ROOT + '/include',
       '-Wno-trigraphs', '-fno-exceptions']
os.makedirs(BUILD, exist_ok=True)
cppout = run([CPP] + inc + [ROOT + '/src/code_entities.cc']).stdout
open(BUILD + '/code_entities.i', 'w', newline='').write(cppout)
flags = ['-quiet', '-fno-exceptions', '-fno-rtti', '-fvtable-thunks', '-g', '-mthumb-interwork',
         '-Wimplicit', '-Wparentheses', '-Werror', '-O2', '-fhex-asm'] + agb
run([STAN + '/tools/agbcc/bin/agbcp.exe'] + flags + [BUILD + '/code_entities.i',
                                                      '-o', BUILD + '/code_entities.s'])
for ext in ('greg', 'flow', 'rtl', 'lreg', 'sched'):
    for cand in (BUILD + '/code_entities.i.' + ext, BUILD + '/code_entities.' + ext,
                 BUILD + '/code_entities.s.' + ext, 'code_entities.i.' + ext):
        if os.path.exists(cand):
            print('dump:', cand)
print('asm :', BUILD + '/code_entities.s')
