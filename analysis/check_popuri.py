import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def s16(a): return struct.unpack_from('<h',rom,a-0x08000000)[0]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
def dump(a,L):
    f=u32(a); n=u32(a+4); arr=u32(a+8)
    L.append('ScheduleInfo 0x%08X  select=0x%08X  %d 套' % (a,f,n))
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: L.append('  [%d] -'%si); continue
        cnt=u16(sp); entp=u32(sp+4)
        L.append('  [%d] %d 段:'%(si,cnt))
        for e in range(min(cnt,40)):
            ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
            if not valid(pp): continue
            np_=u16(pp+4); xs=s16(pp+6); ys=s16(pp+8)
            w=u16(pp+10); loc=w&0x3FF; fac=(w>>10)&3
            L.append('      %s  map=%-3d (%4d,%4d) f%d %dpts'%(hm(t),loc,xs,ys,fac,np_))
    L.append('')
L=[]
for a in (0x080F2C64, 0x080F5228, 0x080F2068, 0x080F12DC): dump(a,L)
print(chr(10).join(L[:90]))