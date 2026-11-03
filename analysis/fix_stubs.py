import os, struct
OUT='D:/Gba/analysis/codemap'
rom=open('D:/Gba/HMCN.gba','rb').read()
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append(dict(addr=int(p[0],16),name=p[1],size=int(p[2]),callers=int(p[3]),
                     callees=[int(x,16) for x in p[4].split(',') if x]))
# 检测「返回常量桩」：<=12B, 单调用, 首指令是 movs r0,#imm
stubs=[]
for r in rows:
    if r['size']<=12 and len(r['callees'])==1:
        o=r['addr']-0x08000000
        h=rom[o]|(rom[o+1]<<8)
        if (h&0xFF00)==0x2000:   # movs r0,#imm
            stubs.append(r)
print('返回常量桩: %d 个' % len(stubs))
for r in stubs[:12]:
    print('  0x%08X %2dB -> 0x%08X  (%s)' % (r['addr'],r['size'],r['callees'][0],r['name']))
print()
# 这些桩不是边界：把它们并入前一个函数（即从入口表里剔除）
stubset=set(r['addr'] for r in stubs)
ents=[r['addr'] for r in rows if r['addr'] not in stubset]
ents.sort()
print('原入口 %d -> 剔除后 %d' % (len(rows), len(ents)))
# 重新计算大小，找最大
newsize=[]
for i,a in enumerate(ents):
    b=ents[i+1] if i+1<len(ents) else 0x08000000+0x0E7A40
    newsize.append((a,b-a))
print()
print('=== 修正后最大的 10 个 ===')
for a,s in sorted(newsize,key=lambda x:-x[1])[:10]:
    nm=[r['name'] for r in rows if r['addr']==a][0]
    print('  0x%08X %6dB %s' % (a,s,nm))