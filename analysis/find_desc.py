
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def find(pat):
    out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
pat=bytes([0x07,0xA0,0x01,0x60,0x08])
r=find(pat)
print('描述符字节 07 A0 01 60 08 出现 %d 处: %s' % (len(r),[hex(x) for x in r[:8]]))
# 也试试 4 字节
pat2=bytes([0x07,0xA0,0x01,0x60])
r2=find(pat2)
print('4字节 07 A0 01 60 出现 %d 处: %s' % (len(r2),[hex(x) for x in r2[:8]]))
