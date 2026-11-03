
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803A6B0
print('地图出口处理跳转表 0x%08X:' % TB)
for i in range(0,52):
    print('  map %2d -> 0x%08X' % (i,u32(TB+i*4)))
