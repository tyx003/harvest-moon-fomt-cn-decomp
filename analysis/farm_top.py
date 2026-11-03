
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for m in (0,):
    o=T+m*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    print('地图 %d  %dx%d  上边界 y=0 的通行情况:' % (m,w,h))
    runs=[]; cur=None
    for x in range(w):
        b=mp[0*w+x]; a=u32(td+b*4); lo=a&0xFFFF
        walk = (lo==0)
        if cur and cur[0]==walk: cur=(walk,cur[1],x)
        else:
            if cur: runs.append(cur)
            cur=(walk,x,x)
    runs.append(cur)
    for walk,s,e in runs:
        if e-s>=0: print('   x %3d-%3d  %s' % (s,e,'可走' if walk else '阻挡'))
