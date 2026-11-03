"""List remaining frozen functions with sizes.

Usage: python analysis/list_asm.py [n]
"""
import io
import os
import re
import subprocess
import sys

ROOT = 'D:/Gba'
CC = ROOT + '/src/code_entities.cc'
REF = ROOT + '/recon/fomt_cn/build/code_entities_cn.o'
NM = 'C:/ARMGNU/bin/arm-none-eabi-nm.exe'


def symbols(obj):
    out = []
    for line in subprocess.run([NM, '--defined-only', obj], capture_output=True, text=True).stdout.splitlines():
        p = line.split()
        if len(p) == 3:
            out.append((int(p[0], 16), p[2]))
    out.sort()
    return out


if not os.path.exists(REF):
    env = dict(os.environ, PATH='C:/msys64/usr/bin;' + os.environ['PATH'])
    subprocess.run(['C:/msys64/usr/bin/make.exe', '-C', ROOT + '/recon/fomt_cn',
                    'build/code_entities_cn.o'], capture_output=True, text=True, env=env)

src = io.open(CC, encoding='utf-8', newline='').read()
asm = set()
for m in re.finditer(r'asm\(', src):
    k = m.start()
    j = src.find(');', k)
    asm.update(re.findall(r'\.globl (\w+)', src[k:j]))

syms = symbols(REF)
total = syms[-1][0] + 0x100
rows = []
for i, (off, name) in enumerate(syms):
    end = syms[i + 1][0] if i + 1 < len(syms) else total
    if name in asm:
        rows.append((end - off, off, name))
rows.sort()
n = int(sys.argv[1]) if len(sys.argv) > 1 else 40
print('%d frozen functions, %d bytes' % (len(rows), sum(r[0] for r in rows)))
for size, off, name in rows[:n]:
    print('  %-24s 0x%06X  %5d' % (name, off, size))
