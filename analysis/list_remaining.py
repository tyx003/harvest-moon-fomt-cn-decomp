import csv, os

ANA = r'D:\Gba\analysis'
rows = list(csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')))

placed = set()
for l in open(os.path.join(ANA, 'placements.txt'), encoding='utf-8'):
    l = l.strip()
    if not l or l.startswith('#'):
        continue
    o = l.split()[2]
    base = os.path.splitext(o[3:] if o.startswith('cn:') else o)[0]
    if base.endswith('_cn'):
        base = base[:-3]
    placed.add(os.path.basename(base))
    placed.add(base)

CN_SRC = {'scene_cn': 'src/scene.cc', 'item_cn': 'src/item.cc',
          'script_engine_cn': 'src/script_engine.cc'}

rem = []
for r in rows:
    obj = r['obj'].replace('\\', '/')
    base = os.path.splitext(os.path.basename(obj))[0]
    if base in placed:
        continue
    rem.append(r)

print('| # | object | USA 起点 | 大小 | CN 起点(估) | match |')
print('|---|---|---|---|---|---|')
for i, r in enumerate(rem, 1):
    print('| %d | `%s` | `%s` | `%s` | `%s` | %s |' % (
        i, r['obj'], r['us_start'], r['us_size'],
        r['cn_start'] or '?', r['match']))
print('\n总计', len(rem))
