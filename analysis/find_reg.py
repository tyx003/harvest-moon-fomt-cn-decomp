
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def find(v):
    pat=struct.pack('<I',v); out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
for name,v in (('REG_BG0CNT 0x04000008',0x04000008),('REG_DISPCNT 0x04000000',0x04000000),('REG_BG0HOFS 0x04000010',0x04000010)):
    h=find(v)
    print('%s: %d 处 %s' % (name,len(h),[hex(x) for x in h[:12]]))
