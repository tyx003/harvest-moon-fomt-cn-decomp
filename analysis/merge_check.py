import os
rom=open('D:/Gba/HMCN.gba','rb').read()
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append((int(p[0],16),p[1],int(p[2]),int(p[3])))
def rets(a,s):
    o=a-0x08000000; n=0
    for i in range(o, min(o+s, len(rom)-2), 2):
        h=rom[i]|(rom[i+1]<<8)
        if h==0x4770 or (h&0xFF00)==0xBD00: n+=1
    return n
print('=== 最大的 12 个函数：内部 return 指令数 ===')
print('   （单一函数通常 <20 个；上百个 = 已被合并）')
for a,n,s,c in sorted(rows,key=lambda x:-x[2])[:12]:
    r=rets(a,s)
    print('  0x%08X %6dB rets=%-4d %s' % (a,s,r,n))