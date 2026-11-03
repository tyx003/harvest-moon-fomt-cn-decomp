import numpy as np
from PIL import Image
vram = open('D:/Gba/mGBA-0.10.3-win64/0x6000000','rb').read()
objs = vram[0x10000:0x18000]
def vmask(o):
    rows = []
    for y in range(8):
        r = 0
        for x in range(8):
            b = objs[o+y*4+x//2]; v = (b>>4) if x&1 else (b&0xF)
            r |= (1 if v else 0) << (7-x)
        rows.append(r)
    return tuple(rows)
vmasks = [vmask(i*32) for i in range(1024)]
imgs = [('p5', r'C:/Users/Administrator/.dsh/attachments/v1/objects/54/541258fe448c0022a96f870fb8f8eff2c81caecc04bf758c51861d5b50f80c15'),
        ('p1', r'C:/Users/Administrator/.dsh/attachments/v1/objects/5b/5b9abc58bafb2609181ba407e6d9f71b7a088f4fe8dda02b780f4bf552d0bb6c'),
        ('p2', r'C:/Users/Administrator/.dsh/attachments/v1/objects/90/907a53149a40b41d704c424b81a7273c33a64e0a8e4fd14c65eebf09eef93b67'),
        ('p3', r'C:/Users/Administrator/.dsh/attachments/v1/objects/d4/d44573be774778a586031bfd9a11582dfc5a1a2df51c1df776ca07eb2d9d6b6d'),
        ('p4', r'C:/Users/Administrator/.dsh/attachments/v1/objects/fa/fa3af6431867cf196325327df4eb24a4bd9c00c8ba80d73ecd95f33f7ccceccf')]
def masks(p):
    im = Image.open(p).convert('RGB'); w,h = im.size; px = im.load(); out = []
    for ty in range(h//8):
        for tx in range(w//8):
            rows = []
            for y in range(8):
                r = 0
                for x in range(8):
                    r |= (0 if px[tx*8+x, ty*8+y] == (0,255,0) else 1) << (7-x)
                rows.append(r)
            out.append(tuple(rows))
    return out
for name, p in imgs:
    ms = masks(p)
    print(name, 'tiles', len(ms))
    for i, m in enumerate(ms):
        hits = [k for k in range(1024) if vmasks[k] == m]
        nz = sum(1 for r in m if r)
        print('   tile %2d (非空行 %d) -> VRAM 命中 %s' % (i, nz, [hex(h) for h in hits[:6]]))