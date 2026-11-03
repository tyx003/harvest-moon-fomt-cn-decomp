
import struct
from PIL import Image, ImageDraw
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (0,5):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    print('=== 地图 %d ===' % i)
    # 找 attr 低16位 不在 {0,1,2} 的格子
    groups={}
    for y in range(h):
        for x in range(w):
            idx=mp[y*w+x]
            attr=struct.unpack_from('<I',rom,td-0x08000000+idx*4)[0]
            lo=attr&0xFFFF
            if lo not in (0,1,2):
                groups.setdefault((idx,attr),[]).append((x,y))
    for (idx,attr),cells in sorted(groups.items(), key=lambda kv:-len(kv[1]))[:8]:
        xs=[c[0] for c in cells]; ys=[c[1] for c in cells]
        print('   attr=0x%08X  低16=0x%04X  %d 格  x:%d-%d y:%d-%d' % (attr,attr&0xFFFF,len(cells),min(xs),max(xs),min(ys),max(ys)))
    print()
