import os, collections
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip().split('\t')
    rows.append(dict(addr=int(p[0],16),name=p[1],size=int(p[2]),callers=int(p[3])))
unnamed=[r for r in rows if r['name'].startswith('sub_')]
auto=[r for r in rows if r['name'].startswith(('get_','wrap_','thunk_'))]
named=[r for r in rows if not r['name'].startswith(('sub_','get_','wrap_','thunk_'))]
print('总计 %d' % len(rows))
print('  已语义命名 %d' % len(named))
print('  自动结构命名 %d (get/wrap/thunk)' % len(auto))
print('  未命名 %d' % len(unnamed))
print()
print('=== 未命名里被调用最多的 25 个（优先命名性价比最高）===')
for r in sorted(unnamed,key=lambda x:-x['callers'])[:25]:
    print('  0x%08X %5dB callers=%4d' % (r['addr'],r['size'],r['callers']))
print()
print('=== 未命名里最大的 12 个（可能是主系统）===')
for r in sorted(unnamed,key=lambda x:-x['size'])[:12]:
    print('  0x%08X %6dB callers=%d' % (r['addr'],r['size'],r['callers']))