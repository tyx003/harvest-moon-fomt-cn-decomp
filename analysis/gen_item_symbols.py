"""生成 item 的字符串符号表 + 新的 .def 文件。

字符串仍留在 ROM 里（.incbin），C++ 只引用符号。
"""
import re

ROM = r'D:\Gba\HMCN.gba'
c = open(ROM, 'rb').read()
BASE = 0x08000000

TABLES = {
    'tool': (0x080E9EEC, 12, 81, 'sToolName%02d', 'sToolDesc%02d'),
    'food': (0x080ED3D8, 16, 171, 'sFoodName%03d', 'sFoodDesc%03d'),
    'article': (0x080EF738, 12, 95, 'sArticleName%03d', 'sArticleDesc%03d'),
}


def u32(a):
    o = a - BASE
    return int.from_bytes(c[o:o + 4], 'little')


def u16(a):
    o = a - BASE
    return int.from_bytes(c[o:o + 2], 'little')


syms = []          # (name, addr)
defs = {}          # kind -> list of (tag, sym_name, sym_desc, extra)

for kind, (T, sz, n, fmt_n, fmt_d) in TABLES.items():
    rows = []
    for i in range(n):
        a = T + i * sz
        np_ = u32(a)
        dp = u32(a + sz - 4)
        nm = fmt_n % i
        dm = fmt_d % i
        syms.append((nm, np_))
        syms.append((dm, dp))
        if kind == 'tool':
            rows.append((i, u16(a + 4)))
        elif kind == 'article':
            rows.append((i, u16(a + 4)))
        else:
            flags = u32(a + 4)
            drink = flags & 1
            stamina = int.from_bytes(c[a - BASE + 5:a - BASE + 6], 'little', signed=True)
            fatigue = int.from_bytes(c[a - BASE + 6:a - BASE + 7], 'little', signed=True)
            icon = u16(a + 8)
            rows.append((i, drink, stamina, fatigue, icon))
    defs[kind] = rows

# 1) 符号 -> symbol_overrides.txt
existing = set()
for line in open(r'D:\Gba\analysis\symbol_overrides.txt', encoding='utf-8'):
    p = line.split()
    if p:
        existing.add(p[0])
add = ['%s 0x%08X' % (n_, a) for n_, a in syms if n_ not in existing]
with open(r'D:\Gba\analysis\symbol_overrides.txt', 'a', encoding='utf-8', newline='\n') as f:
    for l in add:
        f.write(l + '\n')
print('新增符号 %d 个' % len(add))

# 2) 新的 .def
TAGS = {}
for kind in defs:
    path = r'D:\Gba\data\item\%s.def' % kind
    src = open(path, encoding='latin-1').read().splitlines()
    tags = []
    for line in src:
        m = re.match(r'^\s*/\*[^*]*\*/\s*o\(\s*([A-Za-z0-9_]+)\s*,', line)
        if m:
            tags.append(m.group(1))
    TAGS[kind] = tags

out = {}
for kind, rows in defs.items():
    tags = TAGS[kind]
    n = min(len(tags), len(rows))
    lines = ['// 字符串来自 ROM（汉化版原地覆写了日文原串），这里只引用符号。',
             '// 符号定义见 analysis/symbol_overrides.txt，由 gen_assets 写进 cn_data_syms.s。', '']
    for i in range(n):
        t = tags[i]
        if kind == 'tool':
            _, icon = rows[i]
            lines.append('/* %02X */ o( %s, %d, sToolName%02d, sToolDesc%02d )' % (i, t, icon, i, i))
        elif kind == 'article':
            _, icon = rows[i]
            lines.append('/* %02X */ o( %s, %d, sArticleName%03d, sArticleDesc%03d )' % (i, t, icon, i, i))
        else:
            _, drink, stam, fat, icon = rows[i]
            lines.append('/* %02X */ o( %s, %d, %d, %d, %d, sFoodName%03d, sFoodDesc%03d )'
                         % (i, t, drink, stam, fat, icon, i, i))
    out[kind] = '\n'.join(lines) + '\n'

for kind, txt in out.items():
    open(r'D:\Gba\data\item\%s.def.new' % kind, 'w', encoding='utf-8', newline='\n').write(txt)
print('生成 def: ', ', '.join(out))
