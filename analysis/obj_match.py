import csv, re, bisect
from collections import defaultdict
BASE = 0x08000000
us = open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
cn = open(r'D:\Gba\HMCN.gba','rb').read()

MAP = r'D:\Gba\ref\fomt\fomt.map'
lines = open(MAP, encoding='utf-8', errors='replace').read().splitlines()
i = next(k for k, l in enumerate(lines) if l.startswith('.rom '))
objs = []
for l in lines[i:]:
    m = re.match(r'\s*\.(\w+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', l)
    if m and m.group(1).startswith('text'):
        objs.append([m.group(4), int(m.group(2), 16), int(m.group(3), 16)])
    elif l.startswith('.iwram'):
        break

rows = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8')))
byus = {}
for r in rows:
    if r['cn_addr']:
        byus[int(r['us_addr'], 16)] = int(r['cn_addr'], 16)
ustarts = sorted(byus)

out = []
for obj, a, sz in objs:
    k = bisect.bisect_left(ustarts, a)
    if k >= len(ustarts) or ustarts[k] >= a + sz:
        out.append([obj, a, sz, None, None]); continue
    ca = byus[ustarts[k]]
    # compare
    u = us[a - BASE:a - BASE + sz]
    c = cn[ca - BASE:ca - BASE + sz]
    same = sum(1 for x, y in zip(u, c) if x == y)
    out.append([obj, a, sz, ca, same / sz if sz and len(c) == len(u) else 0])

byname = sorted([o for o in out if o[3] is not None], key=lambda o: o[3])
print('objects with CN address:', len([o for o in out if o[3] is not None]), 'of', len(out))
exact = [o for o in byname if o[4] == 1.0]
print('byte-identical objects:', len(exact))
print()
print('first 25 in CN order:')
for o in byname[:25]:
    flag = 'OK  ' if o[4] == 1.0 else '    '
    print(f"  {flag}{o[3]:08X} {o[0]:32s} us=0x{o[2]:05X} match={o[4]:6.1%}")
