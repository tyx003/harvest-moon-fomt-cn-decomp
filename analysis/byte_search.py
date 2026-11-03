
rom=open('D:/Gba/HMCN.gba','rb').read()
def findpat(pat,limit=8):
    out=[]; i=0
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out[:limit]
tests=[(bytes([5,107,18,25]),'map5 x107 y18 -> 25 (byte)'),
       (bytes([5,107,18]),'map5 x107 y18 (byte)'),
       (bytes([107,18,25]),'x107 y18 ->25 (byte)'),
       (bytes([5,77,58,22]),'map5 x77 y58 ->22 (byte)')]
for pat,desc in tests:
    r=findpat(pat)
    print('%-28s %s' % (desc,[hex(x) for x in r]))
