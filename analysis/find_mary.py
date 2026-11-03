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
print('找「07:xx 短途外出、08:xx 回来」的日程:')
for a,e in scheds.items():
    home=e[0][1]
    for k in range(1,len(e)-1):
        t0,m0=e[k]; t1,m1=e[k+1]
        if 50<=t0<=80 and 100<=t1<=140 and m1==home and m0!=home:
            print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))
            break
print()
print('找含 m15 且 10:xx 进入、14:xx 离开的日程:')
for a,e in scheds.items():
    for k in range(len(e)-1):
        t0,m0=e[k]; t1,m1=e[k+1]
        if m0==15 and 230<=t0<=250 and 460<=t1<=500:
            print('  0x%08X  %s' % (a,'  '.join('%s:m%d'%(hm(t),m) for t,m in e)))
            break