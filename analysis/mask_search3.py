import numpy as np, json
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
arr = np.frombuffer(rom, dtype=np.uint8)
imgs = [r'C:/Users/Administrator/.dsh/attachments/v1/objects/54/541258fe448c0022a96f870fb8f8eff2c81caecc04bf758c51861d5b50f80c15',
        r'C:/Users/Administrator/.dsh/attachments/v1/objects/5b/5b9abc58bafb2609181ba407e6d9f71b7a088f4fe8dda02b780f4bf552d0bb6c',
        r'C:/Users/Administrator/.dsh/attachments/v1/objects/90/907a53149a40b41d704c424b81a7273c33a64e0a8e4fd14c65eebf09eef93b67',
        r'C:/Users/Administrator/.dsh/attachments/v1/objects/d4/d44573be774778a586031bfd9a11582dfc5a1a2df51c1df776ca07eb2d9d6b6d',
        r'C:/Users/Administrator/.dsh/attachments/v1/objects/fa/fa3af6431867cf196325327df4eb24a4bd9c00c8ba80d73ecd95f33f7ccceccf']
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
allm = []; owner = []
for k,p in enumerate(imgs):
    for i,m in enumerate(masks(p)): allm.append(m); owner.append((k,i))
def trans(m):
    return sum(bin(r ^ (r>>1)).count('1') for r in m)
order = sorted(range(len(allm)), key=lambda i: -trans(allm[i]))
target = np.array(allm[order[0]], dtype=np.uint32)
print('target tile', owner[order[0]], 'trans', trans(allm[order[0]]))
N = len(arr) - 32
hits = []
CH = 1 << 20
for s in range(0, N, CH):
    e = min(s + CH, N)
    n = e - s
    ok = np.ones(n, dtype=bool)
    for y in range(8):
        b = [arr[s+y*4+k : s+y*4+k+n] for k in range(4)]
        b = [x.astype(np.uint32) for x in b]
        row = ((b[0]&0xF)<<7) | ((b[0]>>4)<<6) | ((b[1]&0xF)<<5) | ((b[1]>>4)<<4) | ((b[2]&0xF)<<3) | ((b[2]>>4)<<2) | ((b[3]&0xF)<<1) | (b[3]>>4)
        ok &= (row == target[y])
        if not ok.any(): break
    idx = np.nonzero(ok)[0]
    for i in idx: hits.append(0x08000000 + s + int(i))
print('hits', len(hits), [hex(h) for h in hits[:12]])