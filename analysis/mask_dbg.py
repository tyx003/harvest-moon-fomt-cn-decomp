import numpy as np
rom=open('D:/Gba/HMCN.gba','rb').read()
arr=np.frombuffer(rom,dtype=np.uint8)
o=0x2AD394
print('bytes:', rom[o:o+8].hex())
def mask_brute(o):
    rows=[]
    for y in range(8):
        r=0
        for x in range(8):
            b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
            r |= (1 if v else 0) << (7-x)
        rows.append(r)
    return rows
print('brute row0', '%02X' % mask_brute(o)[0])
b=[int(arr[o+k]) for k in range(4)]
print('b', [hex(x) for x in b])
row=((b[0]&0xF)<<7)|((b[0]>>4)<<6)|((b[1]&0xF)<<5)|((b[1]>>4)<<4)|((b[2]&0xF)<<3)|((b[2]>>4)<<2)|((b[3]&0xF)<<1)|(b[3]>>4)
print('formula row0', '%02X' % row)