import csv
import os

rows = {}
for r in csv.DictReader(open(r'D:\Gba\analysis\cn_obj_match.csv', encoding='utf-8')):
    rows[r['obj'].replace(chr(92), '/')] = r

placed = set()
for line in open(r'D:\Gba\analysis\placements.txt', encoding='utf-8'):
    line = line.strip()
    if not line:
        continue
    o = line.split()[2]
    if o.startswith('cn:'):
        placed.add(o[3:].replace('_cn.o', ''))
    else:
        placed.add(os.path.basename(o)[:-2])

miss = [(o, int(r['us_size'])) for o, r in rows.items() if os.path.basename(o)[:-2] not in placed]
print('未放置 %d 个:' % len(miss))
for o, s in sorted(miss, key=lambda x: -x[1]):
    print('  %-30s %7d' % (o, s))
