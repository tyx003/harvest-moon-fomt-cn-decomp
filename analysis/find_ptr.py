
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def find(v):
    out=[]; i=0
    pat=struct.pack('<I',v)
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
for v in (0x080A6078,0x080A6079,0x080A5198,0x080A5199,0x0803A638,0x0803A639):
    r=find(v)
    print('0x%08X 被引用 %d 处: %s' % (v,len(r),[hex(x) for x in r[:6]]))
