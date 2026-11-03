import struct
from PIL import Image
rom=open('D:/Gba/HMCN.gba','rb').read()
imgs=[('5',r'C:/Users/Administrator/.dsh/attachments/v1/objects/54/541258fe448c0022a96f870fb8f8eff2c81caecc04bf758c51861d5b50f80c15'),
      ('1',r'C:/Users/Administrator/.dsh/attachments/v1/objects/5b/5b9abc58bafb2609181ba407e6d9f71b7a088f4fe8dda02b780f4bf552d0bb6c'),
      ('2',r'C:/Users/Administrator/.dsh/attachments/v1/objects/90/907a53149a40b41d704c424b81a7273c33a64e0a8e4fd14c65eebf09eef93b67'),
      ('3',r'C:/Users/Administrator/.dsh/attachments/v1/objects/d4/d44573be774778a586031bfd9a11582dfc5a1a2df51c1df776ca07eb2d9d6b6d'),
      ('4',r'C:/Users/Administrator/.dsh/attachments/v1/objects/fa/fa3af6431867cf196325327df4eb24a4bd9c00c8ba80d73ecd95f33f7ccceccf')]
def masks(p):
    im=Image.open(p).convert('RGB'); w,h=im.size
    px=im.load()
    out=[]
    for ty in range(h//8):
        for tx in range(w//8):
            m=[]
            for y in range(8):
                row=0
                for x in range(8):
                    c=px[tx*8+x, ty*8+y]
                    row |= (0 if c==(0,255,0) else 1) << (7-x)
                m.append(row)
            out.append(m)
    return out
allm=[]
for n,p in imgs:
    ms=masks(p)
    print(n, 'tiles:', len(ms))
    allm.extend(ms)
def mask_of(o):
    m=[]
    for y in range(8):
        row=0
        for x in range(8):
            b=rom[o+y*4+x//2]
            v=(b>>4) if x&1 else (b&0xF)
            row |= (1 if v else 0) << (7-x)
        m.append(row)
    return m
# 用第一个非空 tile 搜
probe=next(m for m in allm if any(m))
hits=[o for o in range(0,len(rom)-32) if mask_of(o)==probe]
print('第一个非空 tile 的掩码命中:', len(hits), [hex(0x08000000+h) for h in hits[:10]])