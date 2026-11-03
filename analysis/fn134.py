
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803F574
for k in (0x130,0x131,0x132,0x133,0x134,0x135,0x136,0x137):
    print('  [0x%03X] = 0x%08X' % (k,u32(TB+k*4)))
