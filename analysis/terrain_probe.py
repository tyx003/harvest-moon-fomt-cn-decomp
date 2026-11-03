
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
for i in (0,5,29):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    print('=== 地图 %d  %dx%d  格子数 %d ===' % (i,w,h,w*h))
    for k,nm in ((3,'图层1 +0x0C'),(4,'图层2 +0x10'),(5,'图层3 +0x14')):
        p=u32(o+k*4)
        print('   %s = 0x%08X' % (nm,p))
    t1=u32(o+0x18); t2=u32(o+0x1C)
    print('   +0x18 地形数据 = 0x%08X' % t1)
    print('   +0x1C 地形图   = 0x%08X' % t2)
    print('   +0x18 前 32 字节: %s' % rom[t1-0x08000000:t1-0x08000000+32].hex())
    print('   +0x1C 前 32 字节: %s' % rom[t2-0x08000000:t2-0x08000000+32].hex())
    print()
