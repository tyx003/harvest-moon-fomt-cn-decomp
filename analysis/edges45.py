
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (4,5):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    def attr(x,y):
        idx=mp[y*w+x]
        return u32(td+idx*4)
    print('=== 地图 %d (%dx%d) 四边特殊出口 ===' % (i,w,h))
    for name,cells in (('上 y=0',[(x,0) for x in range(w)]),
                       ('下 y=%d'%(h-1),[(x,h-1) for x in range(w)]),
                       ('左 x=0',[(0,y) for y in range(h)]),
                       ('右 x=%d'%(w-1),[(w-1,y) for y in range(h)])):
        runs=[]; cur=None
        for (x,y) in cells:
            a=attr(x,y); lo=a&0xFFFF; hi=a>>16
            k=(x if y in (0,h-1) else y)
            if hi!=0: kind='事件0x%04X'%hi
            elif lo not in (0,1,2): kind='出口0x%04X'%lo
            else: kind=None
            if cur and cur[0]==kind: cur=(kind,cur[1],k)
            else:
                if cur and cur[0]: runs.append(cur)
                cur=(kind,k,k)
        if cur and cur[0]: runs.append(cur)
        if runs:
            print('  %s:' % name)
            for kind,s,e in runs:
                print('     %3d-%3d  %s' % (s,e,kind))
    print()
