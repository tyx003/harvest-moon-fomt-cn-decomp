"""Compile src/code_entities.cc and compare its .text prefix against the CN reference object.

Usage: python analysis/ce_check.py [n_context_bytes]
"""
import subprocess
import sys
import os

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RECON = os.path.join(ROOT, 'recon', 'fomt_cn')
OBJCOPY = 'C:/ARMGNU/bin/arm-none-eabi-objcopy.exe'
OBJDUMP = 'C:/ARMGNU/bin/arm-none-eabi-objdump.exe'
OURS = os.path.join(RECON, 'build', 'src', 'code_entities.o')
REF = os.path.join(RECON, 'build', 'code_entities_cn.o')
OUT = os.path.join(ROOT, 'analysis', 'tmp_mig2')


def text(obj):
    out = obj + '.ce.bin'
    subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', obj, out],
                   check=True)
    data = open(out, 'rb').read()
    os.remove(out)
    return data


def disasm(obj, start, stop):
    p = subprocess.run([OBJDUMP, '-d', '--start-address=0x%X' % start,
                        '--stop-address=0x%X' % stop, obj],
                       capture_output=True, text=True, encoding='utf-8', errors='replace')
    lines = [l for l in p.stdout.splitlines() if l.strip() and not l.endswith('>')]
    return lines


def main():
    os.makedirs(OUT, exist_ok=True)
    r = subprocess.run(['C:/msys64/usr/bin/make.exe', '-C', RECON, 'build/src/code_entities.o'],
                       capture_output=True, text=True, encoding='utf-8', errors='replace')
    if r.returncode != 0:
        print(r.stdout)
        print(r.stderr)
        return 2

    a = text(OURS)
    b = text(REF)
    n = min(len(a), len(b))
    d = next((i for i in range(n) if a[i] != b[i]), None)
    print('ours %d / ref %d' % (len(a), len(b)))
    if len(a) > len(b):
        print('WARNING: ours longer than ref')
    if d is None:
        print('prefix OK (%d bytes)' % n)
        return 0

    ctx = int(sys.argv[1]) if len(sys.argv) > 1 else 24
    lo = max(0, d - ctx) & ~1
    hi = min(n, d + ctx)
    print('first diff +0x%X' % d)
    print('  ours %s' % a[lo:hi].hex(' '))
    print('  ref  %s' % b[lo:hi].hex(' '))
    print('--- ours ---')
    for l in disasm(OURS, lo, hi):
        print(l)
    print('--- ref ---')
    for l in disasm(REF, lo, hi):
        print(l)
    return 1


if __name__ == '__main__':
    sys.exit(main())
