
import struct
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
def findseq(vals, width):
    pat=b''.join(struct.pack('<H' if width==2 else '<I', v) for v in vals)
    out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
tests=[
 ((5,107,18,25),2,'u16: map5 x107 y18 -> map25'),
 ((107,18,25),2,'u16: x107 y18 map25'),
 ((5,107,18),2,'u16: map5 x107 y18'),
]
for vals,w,desc in tests:
    r=findseq(vals,w)
    print('%-32s %d 处 %s' % (desc,len(r),[hex(x) for x in r[:6]]))
