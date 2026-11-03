import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
def at(e,h):
    m0=(h-6)*60; cur=e[0][1] if e else 0
    for t,m in e:
        if t<=m0: cur=m
    return cur
scheds={}
for a in range(0x080E7A40, 0x084E0CE0, 4):
    cnt=u16(a); p=u32(a+4)
    if not (3<=cnt<=12): continue
    if not (0x080E0000<=p<0x084E0CE0): continue
    ok=0; ents=[]
    for e in range(cnt):
        ep=p+e*8
        t=u16(ep); pp=u32(ep+4)
        if not (0x08000000<=pp<0x08000000+len(rom)): break
        m=u16(pp+10)&0x3FF
        if m>600: break
        ents.append((t,m)); ok+=1
    if ok==cnt and ents==sorted(ents): scheds[a]=ents
print('14:00 和 15:00 都在 m21(海滨) 的日程:')
for a,e in sorted(scheds.items()):
    if at(e,14)==21 and at(e,15)==21:
        print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))
print()
print('11:00-13:00 在非家地图（泉/哥茨家）的日程，且 15:00-19:00 同一个外部地图:')
for a,e in sorted(scheds.items()):
    home=at(e,6)
    m11=at(e,11); m12=at(e,12)
    m15=at(e,15); m16=at(e,16); m18=at(e,18)
    if m11!=home and m11==m12 and m15!=home and m15==m16==m18:
        print('  0x%08X  家m%d  11-13 m%d  15-19 m%d   %s' % (a,home,m11,m15,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))