
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def find(v):
    pat=struct.pack('<I',v); out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
for name,v in (('PAL  0x05000000',0x05000000),('VRAM 0x06000000',0x06000000),('OAM  0x07000000',0x07000000)):
    hits=find(v)
    print('%s 被引用 %d 处: %s' % (name,len(hits),[hex(x) for x in hits[:20]]))
