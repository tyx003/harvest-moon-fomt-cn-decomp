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
    if ok==cnt and ents==sorted(ents): scheds[a]=ents
print('A) 18:00 短途外出、19:00 回家（卡莲周日）:')
for a,e in sorted(scheds.items()):
    home=e[0][1]
    ok=False
    for k in range(len(e)-1):
        t0,m0=e[k]; t1,m1=e[k+1]
        if 700<=t0<=740 and 760<=t1<=800 and m1==home and m0!=home: ok=True
    if ok and len(e)<=6:
        print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))
print()
print('B) 15:00-19:00 在同一张图（达特的店）:')
for a,e in sorted(scheds.items()):
    for k in range(len(e)-1):
        t0,m0=e[k]; t1,m1=e[k+1]
        if 530<=t0<=560 and 760<=t1<=800 and m0==m1 and m0!=e[0][1]:
            print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))
            break