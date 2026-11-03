"""Report how much of code_entities.o is still frozen asm versus compiled C++.

Usage: python analysis/progress.py [file.cc] [ref.o]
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
    r = subprocess.run([NM, '--defined-only', obj], capture_output=True, text=True)
    out = []
    for line in r.stdout.splitlines():
        p = line.split()
        if len(p) == 3:
            out.append((int(p[0], 16), p[2]))
    out.sort()
    return out


def asm_names(path):
    src = io.open(path, encoding='utf-8', newline='').read()
    names = set()
    for m in re.finditer(r'asm\(', src):
        k = m.start()
        j = src.find(');', k)
        names.update(re.findall(r'\.globl (\w+)', src[k:j]))
    return names


if not os.path.exists(REF):
    env = dict(os.environ, PATH='C:/msys64/usr/bin;' + os.environ['PATH'])
    subprocess.run(['C:/msys64/usr/bin/make.exe', '-C', ROOT + '/recon/fomt_cn',
                    'build/code_entities_cn.o'], capture_output=True, text=True, env=env)

syms = symbols(REF)
asm = asm_names(CC)
total = syms[-1][0] + 0x200 if syms else 0
# rebuild .text size from the object
import struct
sec = subprocess.run(['C:/ARMGNU/bin/arm-none-eabi-objdump.exe', '-h', REF],
                     capture_output=True, text=True).stdout
for line in sec.splitlines():
    m = re.match(r'\s*\d+\s+\.text\s+([0-9a-f]+)\s+([0-9a-f]+)', line)
    if m:
        total = int(m.group(1), 16)

bytes_asm = 0
bytes_cpp = 0
n_asm = n_cpp = 0
for i, (off, name) in enumerate(syms):
    end = syms[i + 1][0] if i + 1 < len(syms) else total
    size = max(0, end - off)
    if name in asm:
        bytes_asm += size
        n_asm += 1
    else:
        bytes_cpp += size
        n_cpp += 1

print('code_entities .text : %d 字节 (0x%X)' % (total, total))
print('  C++ 函数          : %d 个, %d 字节 (%.1f%%)' % (n_cpp, bytes_cpp, 100.0 * bytes_cpp / total))
print('  冻结 asm          : %d 个, %d 字节 (%.1f%%)' % (n_asm, bytes_asm, 100.0 * bytes_asm / total))
print('  无名/空隙         : %d 字节' % (total - bytes_asm - bytes_cpp))
print()
print('接下来能转的 asm 函数（按大小）:')
cand = []
for i, (off, name) in enumerate(syms):
    end = syms[i + 1][0] if i + 1 < len(syms) else total
    if name in asm:
        cand.append((end - off, off, name))
cand.sort()
for size, off, name in cand[:15]:
    print('  %-22s 0x%06X  %5d 字节' % (name, off, size))
