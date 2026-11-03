
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
i=5
o=T+i*0x28
w=u16(o+0x20); h=u16(o+0x22)
td=u32(o+0x18); tm=u32(o+0x1C)
mp=rom[tm-0x08000000:tm-0x08000000+w*h]
def attr(x,y):
    idx=mp[y*w+x]
    return struct.unpack_from('<I',rom,td-0x08000000+idx*4)[0]
print('地图 5 (%dx%d) 四边格子:' % (w,h))
for edge,cells in (('上边 y=0',[(x,0) for x in range(w)]),
                   ('下边 y=%d'%(h-1),[(x,h-1) for x in range(w)]),
                   ('左边 x=0',[(0,y) for y in range(h)]),
                   ('右边 x=%d'%(w-1),[(w-1,y) for y in range(h)])):
    runs=[]; cur=None
    for (x,y) in cells:
        a=attr(x,y); lo=a&0xFFFF
        key=(x if y in (0,h-1) else y)
        if cur and cur[0]==lo:
            cur=(lo,cur[1],key)
        else:
            if cur: runs.append(cur)
            cur=(lo,key,key)
    if cur: runs.append(cur)
    print(' %s:' % edge)
    for lo,s,e in runs:
        tag='可走' if lo==0 else ('阻挡' if lo in (1,2) else '特殊0x%04X'%lo)
        print('    %3d-%3d  attr低16=0x%04X  %s' % (s,e,lo,tag))
