
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
T=0x08105A24
o=T+64*0x28
print('表尾后 0x%08X 起 64 字节:' % o)
print('  ', rom[o-0x08000000:o-0x08000000+64].hex())
# 表后是不是又一个结构？看第 65 条是否像表项
for k in (0,1,2):
    p=[struct.unpack_from('<I',rom,o-0x08000000+k*0x28+j*4)[0] for j in range(6)]
    w=struct.unpack_from('<H',rom,o-0x08000000+k*0x28+0x20)[0]
    h=struct.unpack_from('<H',rom,o-0x08000000+k*0x28+0x22)[0]
    ok=all(0x08000000<=x<0x08000000+len(rom) for x in p)
    print('  第 %d 条: w=%d h=%d 指针合法=%s %s' % (65+k,w,h,ok,['0x%08X'%x for x in p]))
