
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
# 找 movs rX,#0xA0 后跟 lsls rX,rX,#19  => 0x05000000
hits=[]
for i in range(0,0x0E7A40-4,2):
    a=rom[i]|(rom[i+1]<<8)
    b=rom[i+2]|(rom[i+3]<<8)
    for r in range(8):
        movs=0x2000|(r<<8)|0xA0
        lsls=0x0000|(19<<6)|(r<<3)|r
        if a==movs and b==lsls:
            hits.append(0x08000000+i)
print('构造 0x05000000 的位置: %d' % len(hits))
print([hex(x) for x in hits[:20]])
# 也找 movs #0xC0 + lsls #19 => 0x06000000 (VRAM)
hits2=[]
for i in range(0,0x0E7A40-4,2):
    a=rom[i]|(rom[i+1]<<8)
    b=rom[i+2]|(rom[i+3]<<8)
    for r in range(8):
        movs=0x2000|(r<<8)|0xC0
        lsls=0x0000|(19<<6)|(r<<3)|r
        if a==movs and b==lsls:
            hits2.append(0x08000000+i)
print('构造 0x06000000 的位置: %d' % len(hits2))
print([hex(x) for x in hits2[:20]])
