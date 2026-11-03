
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
o=T+5*0x28
w=u16(o+0x20); h=u16(o+0x22)
td=u32(o+0x18); tm=u32(o+0x1C)
print('CN map5 %dx%d terrainData=0x%08X terrainMap=0x%08X' % (w,h,td,tm))
for (x,y) in ((107,18),(77,58)):
    idx=rom[tm-0x08000000+y*w+x]
    attr=u32(td+idx*4)
    print('  (%d,%d) idx=%d attr=0x%08X event=0x%04X' % (x,y,idx,attr,attr>>16))
