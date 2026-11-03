
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (5,0,29):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    groups={}
    for y in range(h):
        for x in range(w):
            idx=mp[y*w+x]
            attr=struct.unpack_from('<I',rom,td-0x08000000+idx*4)[0]
            hi=attr>>16; lo=attr&0xFFFF
            if hi!=0:
                groups.setdefault((hi,lo),[]).append((x,y))
    print('=== 地图 %d (%dx%d) 内部特殊格（高16位非0）===' % (i,w,h))
    for (hi,lo),cells in sorted(groups.items(), key=lambda kv:-len(kv[1])):
        xs=[c[0] for c in cells]; ys=[c[1] for c in cells]
        print('   id=0x%04X 低16=0x%04X  %2d格  x:%3d-%3d y:%3d-%3d' % (hi,lo,len(cells),min(xs),max(xs),min(ys),max(ys)))
    print()
