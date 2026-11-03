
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
    used=sorted(set(mp))
    print('=== 地图 %d (%dx%d)  用到的地形索引 %d 个 ===' % (i,w,h,len(used)))
    for idx in used[:14]:
        attr=struct.unpack_from('<I',rom,td-0x08000000+idx*4)[0]
        n=mp.count(idx)
        print('   [%3d] attr=0x%08X  %6d 格  高16位=0x%04X 低16位=0x%04X' % (idx,attr,n,attr>>16,attr&0xFFFF))
    print()
