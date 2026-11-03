import os, collections
OUT='D:/Gba/analysis/codemap'
names={}
for line in open(os.path.join(OUT,'names_layer1.sym')):
    p=line.split()
    if len(p)==2: names[int(p[0],16)]=p[1]
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append([int(p[0],16),p[1],int(p[2]),int(p[3]),p[4],p[5]])
hit=0
for r in rows:
    if r[0] in names: r[1]=names[r[0]]; hit+=1
print('layer1 覆盖: %d' % hit)
with open(os.path.join(OUT,'functions.tsv'),'w') as fh:
    fh.write('addr\tname\tsize\tcallers\tcallees\tdata_refs\n')
    for r in rows: fh.write('%08X\t%s\t%d\t%d\t%s\t%s\n' % tuple(r))
with open(os.path.join(OUT,'code.sym'),'w') as fh:
    for r in rows: fh.write('%08X %s\n' % (r[0],r[1]))
def cls(n):
    for sep in ('_ctor','_dtor'):
        if sep in n: return n.split(sep)[0]
    if '_' in n: return n.split('_')[0]
    return None
groups=collections.defaultdict(list)
for r in rows:
    c=cls(r[1])
    if c and not c.startswith(('sub','func','get','wrap','thunk')) and len(c)>2:
        groups[c].append(r)
big=sorted(groups.items(), key=lambda kv:-len(kv[1]))[:30]
print()
print('=== layer3: 模块聚合（前 30）===')
for c,ms in big:
    print('  %-24s %3d 个  %s' % (c,len(ms),[hex(m[0]) for m in sorted(ms,key=lambda x:x[0])][:4]))
with open(os.path.join(OUT,'modules.tsv'),'w') as fh:
    fh.write('module\tcount\taddrs\n')
    for c,ms in sorted(groups.items()):
        fh.write('%s\t%d\t%s\n' % (c,len(ms),','.join('%08X'%m[0] for m in sorted(ms,key=lambda x:x[0]))))
print()
print('模块数: %d, 已归类函数: %d' % (len(groups), sum(len(v) for v in groups.values())))