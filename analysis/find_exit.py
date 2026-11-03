
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def find16(v):
    pat=struct.pack('<H',v); out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
for v in (0x0298,0x02B0,0x05EC,0x05F4,0x0238):
    h=find16(v)
    print('0x%04X 出现 %d 次: %s' % (v,len(h),[hex(x) for x in h[:8]]))
