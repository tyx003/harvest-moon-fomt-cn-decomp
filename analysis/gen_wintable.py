import os
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append((int(p[0],16),p[1],int(p[2]),int(p[3])))
sel=[r for r in rows if 0x0804F530 <= r[0] < 0x08050C60]
lines=[]
for a,n,sz,c in sel:
    lines.append('| `0x%08X` | `%s` | %d | %d |' % (a,n,sz,c))
open('D:/Gba/analysis/_wintable.md','w',encoding='utf-8').write('\n'.join(lines))
print('函数数:', len(sel), '总字节:', sum(r[2] for r in sel))