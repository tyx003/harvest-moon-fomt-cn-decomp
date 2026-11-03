import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def find_infos():
    out=[]
    for a in range(0x080E7A40, 0x084E0CE0, 4):
        f=u32(a); n=u32(a+4); p=u32(a+8)
        if not (0x08000000<=f<0x08000000+0x0E7A40) or not (1<=n<=16): continue
        if not (0x080E0000<=p<0x084E0CE0): continue
        ok=0
        for i in range(n):
            q=p+i*4
            if not (0x080E0000<=q<0x084E0CE0): break
            v=u32(q)
            if v==0 or (0x080E0000<=v<0x084E0CE0): ok+=1
        if ok==n: out.append(a)
    return out
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
# 找「10:00 左右离开家，11:00 左右回来」的日程
print('扫描：某个时段在 10:0x 离开、11:0x 返回的日程')
for a in find_infos():
    n=u32(a+4); arr=u32(a+8)
    for si in range(n):
        sp=u32(arr+si*4)
        if sp==0: continue
        cnt=u16(sp); entp=u32(sp+4)
        ents=[]
        for e in range(min(cnt,40)):
            ep=entp+e*8; t=u16(ep); pp=u32(ep+4)
            if not valid(pp): continue
            loc=u16(pp+10)&0x3FF
            ents.append((t,loc))
        for k in range(len(ents)-2):
            t0,m0=ents[k]; t1,m1=ents[k+1]; t2,m2=ents[k+2]
            if 235<=t1<=250 and 290<=t2<=315 and m0==m2 and m1!=m0:
                print('  0x%08X [%d]  %s:m%d -> %s:m%d -> %s:m%d' % (a,si,hm(t0),m0,hm(t1),m1,hm(t2),m2))