
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for m in (4,5):
    o=T+m*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    print('=== map %d (%dx%d) terrainData 0x%08X ===' % (m,w,h,td))
    seen=set()
    for (x,y) in [(161,0),(12,87),(157,87),(0,0)]:
        b=mp[y*w+x]
        a=u32(td+b*4)
        print('   (%3d,%2d) idx=%-3d attr=0x%08X  hi=0x%04X lo=0x%04X' % (x,y,b,a,a>>16,a&0xFFFF))
    print('   非0/1/2 的低16值:', sorted({(u32(td+b*4)&0xFFFF) for b in set(mp) if (u32(td+b*4)&0xFFFF) not in (0,1,2)}))
