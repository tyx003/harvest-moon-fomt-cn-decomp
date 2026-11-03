import numpy as np
rom=open('D:/Gba/HMCN.gba','rb').read()
arr=np.frombuffer(rom,dtype=np.uint8)
def mask_brute(o):
    rows=[]
    for y in range(8):
        r=0
        for x in range(8):
            b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
            r |= (1 if v else 0) << (7-x)
        rows.append(r)
    return rows
o=0x2AD394
tgt=mask_brute(o)
print('test mask', ['%02X'%r for r in tgt])
t=np.array(tgt,dtype=np.uint32)
N=len(arr)-32
hits=[]
for s in range(0,N,1<<20):
    e=min(s+(1<<20),N); n=e-s
    ok=np.ones(n,dtype=bool)
    for y in range(8):
        b=[arr[s+y*4+k:s+y*4+k+n].astype(np.uint32) for k in range(4)]
        row=((b[0]&0xF)<<7)|((b[0]>>4)<<6)|((b[1]&0xF)<<5)|((b[1]>>4)<<4)|((b[2]&0xF)<<3)|((b[2]>>4)<<2)|((b[3]&0xF)<<1)|(b[3]>>4)
        ok &= (row==t[y])
        if not ok.any(): break
    for i in np.nonzero(ok)[0]: hits.append(s+int(i))
print('self-test hits:', len(hits), 'expect >=1, contains target:', o in hits, [hex(h) for h in hits[:5]])