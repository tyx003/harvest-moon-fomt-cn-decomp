import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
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
    if ok==cnt: scheds[a]=ents
print('3 段日程，中间段从 09:00 前后到 17:00 前后:')
for a,e in sorted(scheds.items()):
    if len(e)!=3: continue
    (t0,m0),(t1,m1),(t2,m2)=e
    if 150<=t1<=220 and 600<=t2<=740 and m0==m2 and m1!=m0:
        print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))