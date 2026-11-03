
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
# 找 cmp rX,#0x70
hits=[]
for i in range(0,0x0E7A40,2):
    h=rom[i]|(rom[i+1]<<8)
    if (h&0xFF00)==0x2800 or (h&0xFF00)==0x2900 or (h&0xFF00)==0x2A00 or (h&0xFF00)==0x2B00:
        if (h&0xFF)==0x70:
            hits.append(0x08000000+i)
print('cmp rX,#0x70 共 %d 处' % len(hits))
print([hex(x) for x in hits[:25]])
