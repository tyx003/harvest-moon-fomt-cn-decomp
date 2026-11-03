import struct, json
from PIL import Image
spec_path='D:/Gba/analysis/popuri.py'
import importlib.util, sys
spec=importlib.util.spec_from_file_location('dc',spec_path); dc=importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom=open('D:/Gba/HMCN.gba','rb').read()
blocks=json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
imgs=[('5',r'C:/Users/Administrator/.dsh/attachments/v1/objects/54/541258fe448c0022a96f870fb8f8eff2c81caecc04bf758c51861d5b50f80c15'),
      ('1',r'C:/Users/Administrator/.dsh/attachments/v1/objects/5b/5b9abc58bafb2609181ba407e6d9f71b7a088f4fe8dda02b780f4bf552d0bb6c'),
      ('2',r'C:/Users/Administrator/.dsh/attachments/v1/objects/90/907a53149a40b41d704c424b81a7273c33a64e0a8e4fd14c65eebf09eef93b67'),
      ('3',r'C:/Users/Administrator/.dsh/attachments/v1/objects/d4/d44573be774778a586031bfd9a11582dfc5a1a2df51c1df776ca07eb2d9d6b6d'),
      ('4',r'C:/Users/Administrator/.dsh/attachments/v1/objects/fa/fa3af6431867cf196325327df4eb24a4bd9c00c8ba80d73ecd95f33f7ccceccf')]
def masks(p):
    im=Image.open(p).convert('RGB'); w,h=im.size; px=im.load(); out=[]
    for ty in range(h//8):
        for tx in range(w//8):
            rows=[]
            for y in range(8):
                r=0
                for x in range(8):
                    r |= (0 if px[tx*8+x,ty*8+y]==(0,255,0) else 1) << (7-x)
                rows.append(r)
            out.append(tuple(rows))
    return out
allm=[]; owner=[]
for n,p in imgs:
    ms=masks(p)
    for i,m in enumerate(ms): allm.append(m); owner.append((n,i))
def transitions(m):
    t=0
    for r in m: t += bin(r ^ (r>>1)).count('1')
    return t
order=sorted(range(len(allm)), key=lambda i:-transitions(allm[i]))
print('最复杂 tile:', [(owner[i], transitions(allm[i])) for i in order[:6]])
target=allm[order[0]]
print('目标掩码:', ['%02X'%r for r in target])
def tile_mask(data,o):
    rows=[]
    for y in range(8):
        r=0
        for x in range(8):
            b=data[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
            r |= (1 if v else 0) << (7-x)
        rows.append(r)
    return tuple(rows)
raw_hits=[0x08000000+o for o in range(0,len(rom)-32) if tile_mask(rom,o)==target]
print('ROM 原始命中:', len(raw_hits), [hex(h) for h in raw_hits[:8]])
blk_hits=[]
for a,s,f in blocks:
    try: data=dec(a)
    except Exception: continue
    for o in range(0, len(data)-32):
        if tile_mask(data,o)==target: blk_hits.append((a,o))
print('解压块内命中:', len(blk_hits), [(hex(a),hex(o)) for a,o in blk_hits[:8]])