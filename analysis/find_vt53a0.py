
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def find(v):
    out=[];i=0;pat=struct.pack('<I',v)
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
for v in (0x080E53A0,0x080E53A1):
    r=find(v)
    print('0x%08X 作为数据出现 %d 次: %s' % (v,len(r),[hex(x) for x in r[:6]]))
