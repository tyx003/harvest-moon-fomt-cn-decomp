
import struct, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (0,5,29):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    c=collections.Counter(mp)
    print('=== 地图 %d (%dx%d) 地形图分布 ===' % (i,w,h))
    for idx,n in c.most_common(6):
        attr=struct.unpack_from('<I',rom,td-0x08000000+idx*4)[0]
        print('   索引 %3d: %6d 格  attr=0x%08X  bit1=%d  -> %s' % (idx,n,attr,(attr>>1)&1,'可走' if (attr>>1)&1 else '阻挡'))
    print()
