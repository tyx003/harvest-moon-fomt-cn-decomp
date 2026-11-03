import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def ents(sp):
    cnt=u16(sp); entp=u32(sp+4); o=[]
    for e in range(min(cnt,40)):
        ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
        if not valid(pp): continue
        o.append((t, u16(pp+10)&0x3FF))
    return o
def grid(e):
    cells=[]
    for h in range(6,24):
        m0=(h-6)*60; cur=None
        for t,m in e:
            if t<=m0: cur=m
        if cur is None: cur=e[0][1] if e else 0
        cells.append('%2d'%cur)
    return ' '.join(cells)
L=[]
def show(info,title):
    n=u32(info+4); arr=u32(info+8)
    L.append('='*96)
    L.append('%s   ScheduleInfo 0x%08X   select=0x%08X   %d 套' % (title,info,u32(info),n))
    L.append('        ' + ' '.join('%2d'%h for h in range(6,24)))
    L.append('-'*96)
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: continue
        e=ents(sp)
        if not e: continue
        L.append('  [%2d] %s' % (si, grid(e)))
    L.append('')
L.append('地图编号图例:')
L.append('  m0=湖前  m5=过场  m10=?  m11=?  m12=教堂  m14=艾莲家  m15=杂货屋')
L.append('  m16=帕布利家  m19=医院?  m20=医院  m21=?  m25=图书馆?  m29=不在镇上?')
L.append('')
show(0x080F181C,'NPC #2  (24套)')
show(0x080F45D0,'NPC #11 (19套)')
show(0x080F2E40,'NPC #18 (24套)')
show(0x080F3834,'NPC #17 (5套)  <- 同住 m16')
open('D:/Gba/analysis/bachelorette_grid.txt','w',encoding='utf-8').write(chr(10).join(L))
print(chr(10).join(L[:60]))