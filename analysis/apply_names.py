import os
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
    if r[0] in nm and r[1]!=nm[r[0]]: r[1]=nm[r[0]]; hit+=1
with open(os.path.join(OUT,'functions.tsv'),'w') as fh:
    fh.write('addr\tname\tsize\tcallers\tcallees\tdata_refs\n')
    for r in rows: fh.write('%08X\t%s\t%d\t%d\t%s\t%s\n' % tuple(r))
with open(os.path.join(OUT,'code.sym'),'w') as fh:
    for r in rows: fh.write('%08X %s\n' % (r[0],r[1]))
print('更新名字: %d' % hit)
for r in rows:
    if r[0] in nm: print('   0x%08X  %s' % (r[0],r[1]))