
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
T=0x08105A24
print('表项 %d 结束于 0x%08X' % (65, T+66*0x28-1))
o=T+66*0x28
print('之后 96 字节 (0x%08X):' % o)
for k in range(0,96,16):
    print('  0x%08X: %s' % (o+k, rom[o-0x08000000+k:o-0x08000000+k+16].hex()))
print()
print('可用于新块的空闲区:')
print('  0x087BB100 - 0x087FFFFF   275.75 KB  (0xFF 填充)')
print('  0x08792D20 - 0x087AFFFF   116.72 KB  (0xFF 填充)')
