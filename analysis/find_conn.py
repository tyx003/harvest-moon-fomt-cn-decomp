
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
 (struct.pack('<HHH',6,104,24),'u16: 6,104,24'),
 (struct.pack('<HHH',104,24,6),'u16: 104,24,6'),
 (bytes([6,104,24]),'u8: 6,104,24'),
 (bytes([104,24,6]),'u8: 104,24,6'),
 (struct.pack('<II',104<<16,24<<16),'u32 Q16: 104<<16, 24<<16'),
 (struct.pack('<HH',104,24),'u16: 104,24'),
]
for pat,desc in tests:
    r=find(pat)
    print('%-28s %4d 处  %s' % (desc,len(r),[hex(x) for x in r[:6]]))
