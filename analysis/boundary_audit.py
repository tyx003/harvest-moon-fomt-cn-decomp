import os, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append((int(p[0],16),p[1],int(p[2]),int(p[3])))
def prev_kind(a):
    o=a-0x08000000
    if o<2: return 'start'
    p=rom[o-2]|(rom[o-1]<<8)
    if p==0x4770: return 'bx lr'
    if (p&0xFF00)==0xBD00: return 'pop pc'
    if p in (0x46C0,0x0000,0x0001): return 'padding'
    if (p&0xF800)==0xE000: return 'b'
    if p==0x4700: return 'bx r0'
    return 'mid'
kinds=collections.Counter(prev_kind(a) for a,_,_,_ in rows)
print('入口前一条指令的类型分布:')
for k,v in kinds.most_common(): print('   %-8s %4d' % (k,v))
print()
sus=[(a,n,s,c) for a,n,s,c in rows if prev_kind(a)=='mid']
print('前一条不是终止符的入口（可疑）: %d' % len(sus))
print('   按大小排序，前 12:')
for a,n,s,c in sorted(sus,key=lambda x:-x[2])[:12]:
    print('      0x%08X %6dB callers=%-4d %s' % (a,s,c,n))
print()
# 小节：BL 目标 vs 序言
bl_hits=[(a,n,s,c) for a,n,s,c in sus if c>0]
print('其中被 bl 调用的: %d （说明是真实的函数入口，只是前一条是数据/跳表）' % len(bl_hits))