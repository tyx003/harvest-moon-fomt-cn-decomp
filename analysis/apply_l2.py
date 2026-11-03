import os, collections
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append([int(p[0],16),p[1],int(p[2]),int(p[3]),p[4],p[5]])
nm={}
for fn in ('names_layer1.sym','names_layer2.sym'):
    for line in open(os.path.join(OUT,fn)):
        q=line.split()
        if len(q)==2: nm[int(q[0],16)]=q[1]
hit=0
for r in rows:
    if r[0] in nm: r[1]=nm[r[0]]; hit+=1
print('layer1+2 覆盖: %d' % hit)
with open(os.path.join(OUT,'functions.tsv'),'w') as fh:
    fh.write('addr\tname\tsize\tcallers\tcallees\tdata_refs\n')
    for r in rows: fh.write('%08X\t%s\t%d\t%d\t%s\t%s\n' % tuple(r))
with open(os.path.join(OUT,'code.sym'),'w') as fh:
    for r in rows: fh.write('%08X %s\n' % (r[0],r[1]))
print()
print('=== 两个 dispatcher 的规模 ===')
for a in (0x08045734,0x08048E24):
    for r in rows:
        if r[0]==a: print('  0x%08X %-16s %6d B  callers=%d' % (a,r[1],r[2],r[3]))