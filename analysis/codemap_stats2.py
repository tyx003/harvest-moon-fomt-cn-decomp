import os
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip().split('\t')
    rows.append(dict(addr=int(p[0],16),name=p[1],size=int(p[2]),callers=int(p[3])))
def real(n): return not (n.startswith('sub_') or n.startswith('func_') or n.startswith(('get_','wrap_','thunk_')))
named=[r for r in rows if real(r['name'])]
funclab=[r for r in rows if r['name'].startswith('func_')]
unnamed=[r for r in rows if r['name'].startswith('sub_')]
auto=[r for r in rows if r['name'].startswith(('get_','wrap_','thunk_'))]
print('总计 %d' % len(rows))
print('  真实语义名 %d' % len(named))
print('  func_XXXX 占位 %d' % len(funclab))
print('  自动结构名 %d' % len(auto))
print('  完全未命名 %d' % len(unnamed))
print()
print('=== 仍未命名的，按调用者数前 25 ===')
for r in sorted(unnamed+funclab,key=lambda x:-x['callers'])[:25]:
    print('  0x%08X %5dB callers=%4d' % (r['addr'],r['size'],r['callers']))
print()
print('=== 最大的 12 个（含已有名）===')
for r in sorted(rows,key=lambda x:-x['size'])[:12]:
    print('  0x%08X %6dB %-40s callers=%d' % (r['addr'],r['size'],r['name'],r['callers']))