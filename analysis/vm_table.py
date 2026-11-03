
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x0803ED74
print('操作码跳转表 0x%08X:' % TB)
for i in range(0x25):
    p=u32(TB+i*4)
    print('   0x%02X -> 0x%08X' % (i,p))
