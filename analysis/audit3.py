"""按 placement 逐条列出：地址 / 大小 / 当前构建 / 是否有同名 .cc。"""
import os

ROOT = r'D:\Gba'
PL = os.path.join(ROOT, 'analysis', 'placements.txt')
src_files = set(os.listdir(os.path.join(ROOT, 'src')))

rows = []
for line in open(PL, encoding='utf-8'):
    f = line.split()
    if not f:
        continue
    addr = int(f[0], 16)
    size = int(f[1], 16)
    spec = f[2]
    sec = f[3] if len(f) > 3 else '.text'
    if spec.startswith('cn:'):
        base = spec[3:].replace('_cn.o', '')
        mode = '预编译' if base in ('field', 'script_engine', 'barn', 'libgcc_call_via') else 'asm(cn_src)'
    elif spec.startswith('src/'):
        base = os.path.basename(spec)[:-2]
        mode = 'C++'
    else:
        base = os.path.basename(spec)[:-2]
        mode = 'asm(asm)'
    cc = base + '.cc' in src_files or base + '.c' in src_files
    rows.append((addr, size, base, sec, mode, cc))

rows.sort()
groups = {'C++': [], 'asm(cn_src)': [], 'asm(asm)': [], '预编译': []}
for addr, size, base, sec, mode, cc in rows:
    groups.setdefault(mode, []).append((addr, size, base, sec, cc))

for mode in ('asm(cn_src)', 'asm(asm)', '预编译'):
    print('=== %s (%d 条)' % (mode, len(groups.get(mode, []))))
    for addr, size, base, sec, cc in groups.get(mode, []):
        print('  %08X %6d  %-28s %-8s 同名cc:%s' % (addr, size, base, sec, '有' if cc else '无'))
    print()
