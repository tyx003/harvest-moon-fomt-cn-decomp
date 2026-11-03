
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def find(pat):
    out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
tests=[
 (bytes([6,13,3]),'u8: 6,13,3'),
 (bytes([13,3,6]),'u8: 13,3,6'),
 (struct.pack('<HHH',6,13,3),'u16: 6,13,3'),
 (struct.pack('<HHH',13,3,6),'u16: 13,3,6'),
 (bytes([13,3]),'u8: 13,3 (格坐标)'),
 (struct.pack('<HH',13,3),'u16: 13,3'),
]
for pat,desc in tests:
    r=find(pat)
    print('%-24s %4d 处  %s' % (desc,len(r),[hex(x) for x in r[:6]]))
