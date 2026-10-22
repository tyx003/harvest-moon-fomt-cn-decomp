import os, csv

PL = r'D:\Gba\analysis\placements.txt'
STAN = r'D:\Gba\ref\fomt'

rows = []
for l in open(PL, encoding='utf-8'):
    l = l.strip()
    if not l or l.startswith('#'):
        continue
    f = l.split()
    addr = int(f[0], 16); size = int(f[1], 16); obj = f[2]
    sec = f[3] if len(f) > 3 else '.text'
    rows.append((addr, size, obj, sec))

def kind(obj):
    if obj.startswith('cn:'):
        name = obj[3:]
        base = name.replace('_cn.o', '')
        for pre, ext, k in (('src', '.cc', 'C++'), ('asm', '.s', 'ASM')):
            if os.path.exists(os.path.join(STAN, pre, base + ext)):
                return k + ' (CN 自建)'
        return 'CN 自建'
    if obj.startswith('src/'):
        base = os.path.splitext(obj)[0]
        for ext in ('.cc', '.c'):
            if os.path.exists(os.path.join(STAN, base + ext)):
                return 'C++' if ext == '.cc' else 'C'
        return 'C++?'
    if obj.startswith('asm/'):
        return 'ASM'
    return '?'

cpp, asm_, other = [], [], []
for addr, size, obj, sec in sorted(rows):
    k = kind(obj)
    (cpp if k.startswith('C') else asm_ if k.startswith('ASM') else other).append(
        ('0x%08X' % addr, '0x%X' % size, obj, k))

def table(title, items):
    print('\n### ' + title + '（%d）\n' % len(items))
    print('| # | CN 地址 | 大小 | 对象 | 来源 |')
    print('|---|---|---|---|---|')
    for i, (a, s, o, k) in enumerate(items, 1):
        print('| %d | `%s` | `%s` | `%s` | %s |' % (i, a, s, o, k))

table('C++ 源（src/*.cc 编译）', cpp)
table('汇编源（asm/*.s）', asm_)
if other:
    table('其它（数据段等）', other)
