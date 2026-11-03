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
        m0=(h-6)*60
        cur=None
        for t,m in e:
            if t<=m0: cur=m
        if cur is None: cur=e[0][1] if e else 0
        cells.append('%2d' % cur)
    return ' '.join(cells)
def show(info,title):
    n=u32(info+4); arr=u32(info+8)
    print('='*96)
    print('%s   ScheduleInfo 0x%08X   select=0x%08X   %d 套' % (title, info, u32(info), n))
    print('       ' + ' '.join('%2d'%h for h in range(6,24)))
    print('-'*96)
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: continue
        e=ents(sp)
        if not e: continue
        print('  [%2d] %s' % (si, grid(e)))
show(0x080F181C,'NPC #2')
show(0x080F45D0,'NPC #11')
show(0x080F2E40,'NPC #18')
print()
print('参考:')
show(0x080F2C64,'NPC #16 帕布利')
show(0x080F55F0,'NPC #20 爱丽')