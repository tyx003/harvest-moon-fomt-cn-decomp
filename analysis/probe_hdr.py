
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
for name,p in (('map0 tiles',0x0842188C),):
    o=p-0x08000000
    print('%s 0x%08X  offset 0x%X' % (name,p,o))
    print('  前 16 字节:', rom[o:o+16].hex())
    print('  字节[0]=0x%02X  24位值=%d' % (rom[o], rom[o]|(rom[o+1]<<8)|(rom[o+2]<<16)))
# 统计 ROM 里 0x70 开头的候选
n=0
for i in range(0x400000,0x800000):
    if rom[i]==0x70:
        sz=rom[i+1]|(rom[i+2]<<8)|(rom[i+3]<<16)
        if 1000<=sz<=40000:
            n+=1
            if n<=8: print('  候选 0x%08X size=%d' % (0x08000000+i,sz))
print('0x400000-0x800000 区间 0x70 候选 %d 个' % n)
