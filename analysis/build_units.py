"""从 USA map 生成迁移单元：每个 object 的 .text（CN 地址来自 cn_obj_match.csv）
和 .rodata（CN 地址 = USA − 0xB60，待 cmp 验证）。"""
import csv, re, os

ANA = r'D:\Gba\analysis'
MAP = r'D:\Gba\ref\fomt\fomt.map'
lines = open(MAP, encoding='utf-8', errors='replace').read().splitlines()
i = next(k for k, l in enumerate(lines) if l.startswith('.rom '))

text = {}     # obj -> (addr, size)
rodata = {}   # obj -> (addr, size)
cur = None
for l in lines[i:]:
    m = re.match(r'\s*\.(\w+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', l)
    if m:
        sec, a, sz, obj = m.group(1), int(m.group(2), 16), int(m.group(3), 16), m.group(4)
        if sec.startswith('text') and sz:
            text[obj] = (a, sz)
        elif sec.startswith('rodata') and sz:
            rodata[obj] = (a, sz)
    elif l.startswith('.iwram'):
        break

match = {}
for r in csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')):
    o = r['obj'].replace(chr(92), '/')
    if r['cn_start']:
        match[o] = (int(r['cn_start'], 16), float(r['match']))

RD = -0xB60
out = []
for obj, (ua, usz) in sorted(text.items()):
    o = obj.replace(chr(92), '/')
    if o not in match:
        continue
    ca, m = match[o]
    out.append((m, o, ca, usz, rodata.get(o)))
out.sort(reverse=True)

with open(os.path.join(ANA, 'units.txt'), 'w', encoding='utf-8', newline='\n') as fp:
    fp.write('# match obj text_addr text_size [rodata_addr rodata_size]\n')
    for m, o, ca, usz, rd in out:
        if rd:
            fp.write('%.4f %s 0x%08X 0x%X 0x%08X 0x%X\n' % (m, o, ca, usz, rd[0] + RD, rd[1]))
        else:
            fp.write('%.4f %s 0x%08X 0x%X\n' % (m, o, ca, usz))
print('units:', len(out), 'with rodata:', sum(1 for x in out if x[4]))
