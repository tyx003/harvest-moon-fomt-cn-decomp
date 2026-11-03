
import struct
rom=open('D:/Gba/Harvest Moon - Friends of Mineral Town (USA).gba','rb').read()
def findseq(vals):
    pat=b''.join(struct.pack('<H',v) for v in vals)
    out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
tests=[((0x02EA,25),'event 0x02EA -> map25'),
       ((0x02EC,22),'event 0x02EC -> map22'),
       ((0x02EA,0x19),'event 0x02EA -> 0x19'),
       ((0x02EC,0x16),'event 0x02EC -> 0x16'),
       ((373,25),'index 373 -> map25'),
       ((374,22),'index 374 -> map22')]
for vals,desc in tests:
    r=findseq(vals)
    print('%-28s %d 处 %s' % (desc,len(r),[hex(x) for x in r[:5]]))
