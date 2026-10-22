import csv, re
from collections import defaultdict, Counter

BASE = 0x08000000
MAP = r'D:\Gba\ref\fomt\fomt.map'

# --- object order + sizes from the (exact) USA map
lines = open(MAP, encoding='utf-8', errors='replace').read().splitlines()
i = next(k for k, l in enumerate(lines) if l.startswith('.rom '))
objs = []          # (order, obj, us_start, us_size)
cur = None
for l in lines[i:]:
    m = re.match(r'\s*\.(\w+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', l)
    if m and m.group(1).startswith('text'):
        objs.append((m.group(4), int(m.group(2), 16), int(m.group(3), 16)))
    elif l.startswith('.iwram'):
        break

# --- per-function CN mapping + identity verdict
rows = {r['us_addr']: r for r in csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8'))}
verdict = {r['us_addr']: r['verdict'] for r in csv.DictReader(open(r'D:\Gba\analysis\disasm_body.csv', encoding='utf-8'))}

byobj = defaultdict(list)
for obj, a, sz in objs:
    byobj[obj].append((a, sz))

plan = []
for obj, a, sz in objs:
    aoff = '%08X' % a
    members = []
    for k in range(len(plan)):
        pass
    plan.append({'obj': obj, 'us_start': a, 'us_size': sz})
# attach functions per object using address ranges
starts = [p['us_start'] for p in plan]
import bisect
for r in rows.values():
    ua = int(r['us_addr'], 16)
    k = bisect.bisect_right(starts, ua) - 1
    if k < 0: continue
    p = plan[k]
    if ua < p['us_start'] + p['us_size']:
        p.setdefault('fns', []).append(r)

out = []
for p in plan:
    fns = p.get('fns', [])
    cn = [int(f['cn_addr'], 16) for f in fns if f['cn_addr']]
    cn_end = [int(f['cn_addr'], 16) + int(f['size_cn']) for f in fns if f['cn_addr'] and f['size_cn']]
    v = Counter(verdict.get(f['us_addr'], '?') for f in fns)
    out.append({
        'obj': p['obj'], 'us_start': '%08X' % p['us_start'], 'us_size': p['us_size'],
        'fns': len(fns), 'mapped': len(cn),
        'cn_start': ('%08X' % min(cn)) if cn else '',
        'cn_len': (max(cn_end) - min(cn)) if cn and cn_end else '',
        'same': v['same-body'], 'diff': sum(x for k, x in v.items() if k.startswith('diff')),
        'other': sum(x for k, x in v.items() if k not in ('same-body',) and not k.startswith('diff')),
        'pct_same': round(100 * v['same-body'] / len(fns), 1) if fns else 0,
    })

# cn order
out2 = [o for o in out if o['cn_start']]
out2.sort(key=lambda o: int(o['cn_start'], 16))
with open(r'D:\Gba\analysis\cn_migration_plan.csv', 'w', newline='', encoding='utf-8') as fp:
    w = csv.DictWriter(fp, fieldnames=list(out2[0].keys())); w.writeheader(); w.writerows(out2)

print('objects:', len(out), 'with CN address:', len(out2))
print('fully same-body objects:', sum(1 for o in out2 if o['pct_same'] == 100.0))
print('  of which size matches (cn_len == us_size):',
      sum(1 for o in out2 if o['pct_same'] == 100.0 and o['cn_len'] == o['us_size']))
print()
print('first 20 in CN order:')
for o in out2[:20]:
    flag = 'OK ' if (o['pct_same'] == 100.0 and o['cn_len'] == o['us_size']) else '   '
    print(f"  {flag}{o['cn_start']} {o['obj']:34s} us={o['us_size']:5d} cn={str(o['cn_len']):>5s} same={o['pct_same']:5.1f}%")
