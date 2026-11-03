import numpy as np, json, importlib.util, sys
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py'); dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
extra = json.load(open('D:/Gba/analysis/out/popuri_extra.json'))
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
allm = []
for p in imgs: allm.extend(masks(p))
def search(arr, tgt):
    t = np.array(tgt, dtype=np.uint32); N = len(arr)-32; hits=[]; CH = 1<<20
    for s in range(0, N, CH):
        e = min(s+CH, N); n = e-s
        ok = np.ones(n, dtype=bool)
        for y in range(8):
            b = [arr[s+y*4+k : s+y*4+k+n].astype(np.uint32) for k in range(4)]
            row = (((b[0]&0xF)>0).astype(np.uint32)<<7) | (((b[0]>>4)>0).astype(np.uint32)<<6) \
                | (((b[1]&0xF)>0).astype(np.uint32)<<5) | (((b[1]>>4)>0).astype(np.uint32)<<4) \
                | (((b[2]&0xF)>0).astype(np.uint32)<<3) | (((b[2]>>4)>0).astype(np.uint32)<<2) \
                | (((b[3]&0xF)>0).astype(np.uint32)<<1) | ((b[3]>>4)>0).astype(np.uint32)
            ok &= (row == t[y])
            if not ok.any(): break
        for i in np.nonzero(ok)[0]: hits.append(s+int(i))
    return hits
tot=0
for a,s,f in extra:
    data = dc.unpack(rom, a-0x08000000)[0]
    arr = np.frombuffer(bytes(data), dtype=np.uint8)
    n=0
    for m in allm[:20]:
        h = search(arr, m)
        if h: n+=1; print('  0x%08X hit at %s' % (a,[hex(x) for x in h[:3]]))
    print('0x%08X matched tiles %d/20' % (a,n))
    tot+=n
print('total', tot)