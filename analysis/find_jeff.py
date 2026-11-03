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
print('A) 杰夫周二：教堂(m12) 9-11 → 医院(m19) 11-13')
for a,e in sorted(scheds.items()):
    if at(e,9)==12 and at(e,10)==12 and at(e,11)==19 and at(e,12)==19:
        print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))
print()
print('B) 沙夏周二：m16(养鸡场) 10-12 → m14(艾莲家) 12-14')
for a,e in sorted(scheds.items()):
    if at(e,10)==16 and at(e,11)==16 and at(e,12)==14 and at(e,13)==14:
        print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))
print()
print('C) 含 m12 和 m19 且 m12 在前:')
for a,e in sorted(scheds.items()):
    ms=[m for _,m in e]
    if 12 in ms and 19 in ms and ms.index(12)<ms.index(19):
        print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))