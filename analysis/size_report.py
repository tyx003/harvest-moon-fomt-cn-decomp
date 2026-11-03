"""Size distribution of the remaining frozen asm in code_entities.cc."""
import io, re, subprocess

ROOT = 'D:/Gba'
CC = ROOT + '/src/code_entities.cc'
REF = ROOT + '/recon/fomt_cn/build/code_entities_cn.o'
NM = 'C:/ARMGNU/bin/arm-none-eabi-nm.exe'

src = io.open(CC, encoding='utf-8', newline='').read()
asm = set()
for m in re.finditer(r'asm\(', src):
    k = m.start(); j = src.find(');', k)
    asm.update(re.findall(r'\.globl (\w+)', src[k:j]))

syms = []
for line in subprocess.run([NM, '--defined-only', REF], capture_output=True, text=True).stdout.splitlines():
    p = line.split()
    if len(p) == 3:
        syms.append((int(p[0], 16), p[2]))
syms.sort()
total = syms[-1][0] + 0x100
rows = []
for i, (off, name) in enumerate(syms):
    end = syms[i + 1][0] if i + 1 < len(syms) else total
    if name in asm:
        rows.append((end - off, off, name))
frozen = sum(r[0] for r in rows)
rows.sort(reverse=True)
print('frozen: %d functions, %d bytes' % (len(rows), frozen))
cum = 0
for size, off, name in rows[:25]:
    cum += size
    print('  %-24s 0x%06X %6d  cum %5.1f%%' % (name, off, size, 100.0 * cum / frozen))
print()
for threshold in (100, 200, 400, 800, 1500):
    sel = [r for r in rows if r[0] >= threshold]
    print('>= %4d bytes: %3d functions, %6d bytes' % (threshold, len(sel), sum(r[0] for r in sel)))
