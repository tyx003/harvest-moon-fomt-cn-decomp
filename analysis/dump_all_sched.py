import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def s16(a): return struct.unpack_from('<h',rom,a-0x08000000)[0]
def u8(a): return rom[a-0x08000000]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def find_infos():
    out=[]
    for a in range(0x080E7A40, 0x084E0CE0, 4):
        f=u32(a); n=u32(a+4); p=u32(a+8)
        if not (0x08000000<=f<0x08000000+0x0E7A40): continue
        if not (1<=n<=16): continue
        if not (0x080E0000<=p<0x084E0CE0): continue
        ok=0
        for i in range(n):
            q=p+i*4
            if not (0x080E0000<=q<0x084E0CE0): break
            v=u32(q)
            if v==0 or (0x080E0000<=v<0x084E0CE0): ok+=1
        if ok==n: out.append(a)
    return out
def dump(addr,L):
    f=u32(addr); n=u32(addr+4); arr=u32(addr+8)
    L.append('ScheduleInfo @0x%08X  select=0x%08X  schedules=%d' % (addr,f,n))
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: L.append('  [%d] (null)'%si); continue
        cnt=u16(sp); entp=u32(sp+4)
        L.append('  [%d] %d 时段'%(si,cnt))
        for e in range(min(cnt,40)):
            ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
            if not valid(pp): continue
            np_=u16(pp+4); xs=s16(pp+6); ys=s16(pp+8)
            w=u16(pp+10); loc=w&0x3FF; fac=(w>>10)&3; pt=(w>>12)&1
            L.append('    %02d:%02d map=%-3d (%4d,%4d) f%d %2dpts %s'%(t//60,t%60,loc,xs,ys,fac,np_,'B' if pt else 'A'))
            pts=u32(pp)
            if pts and valid(pts) and np_<=32:
                for k in range(np_):
                    b=pts+k*8
                    if pt:
                        c=u16(b); s2=u16(b+2); du=u16(b+4); fl=u16(b+6)
                        L.append('        B%d coord=%-5d spd=%-2d dur=%-3d f%d %s'%(k,c,s2,du,fl&3,'Y' if (fl>>2)&1 else 'X'))
                    else:
                        L.append('        A%d t=%-3d coord=%-5d %s'%(k,u16(b),s16(b+2),'Y' if u8(b+4) else 'X'))
    L.append('')
infos=find_infos()
L=['HMCN (CN) 全部 ScheduleInfo —— 共 %d 个'%len(infos),'']
for a in infos: dump(a,L)
open('D:/Gba/analysis/schedules_cn.txt','w',encoding='utf-8').write(chr(10).join(L))
print('写出 schedules_cn.txt, %d 个 ScheduleInfo, %d 行' % (len(infos), len(L)))