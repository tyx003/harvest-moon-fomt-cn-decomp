
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def find(v):
    pat=struct.pack('<I',v); out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
for t in (0x08105A24,):
    print('引用 0x%08X 的位置: %s' % (t,[hex(x) for x in find(t)[:12]]))
