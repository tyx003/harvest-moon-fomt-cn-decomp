import struct, os
from PIL import Image
PAL='D:/Gba/mGBA-0.10.3-win64/OBJ.pal'
d=open(PAL,'rb').read()
data=d[24:]
print('data bytes',len(data))
imgs=[
 r'C:/Users/Administrator/.dsh/attachments/v1/objects/54/541258fe448c0022a96f870fb8f8eff2c81caecc04bf758c51861d5b50f80c15',
 r'C:/Users/Administrator/.dsh/attachments/v1/objects/5b/5b9abc58bafb2609181ba407e6d9f71b7a088f4fe8dda02b780f4bf552d0bb6c',
 r'C:/Users/Administrator/.dsh/attachments/v1/objects/90/907a53149a40b41d704c424b81a7273c33a64e0a8e4fd14c65eebf09eef93b67',
 r'C:/Users/Administrator/.dsh/attachments/v1/objects/d4/d44573be774778a586031bfd9a11582dfc5a1a2df51c1df776ca07eb2d9d6b6d',
 r'C:/Users/Administrator/.dsh/attachments/v1/objects/fa/fa3af6431867cf196325327df4eb24a4bd9c00c8ba80d73ecd95f33f7ccceccf',
]
cols=set()
for p in imgs:
    im=Image.open(p).convert('RGBA')
    print(os.path.basename(p)[:8], im.size)
    for px in im.getdata():
        if px[3] < 128: continue
        r,g,b=px[:3]
        cols.add(((r>>3) | ((g>>3)<<5) | ((b>>3)<<10)))
print('图里出现的 BGR555 颜色数:', len(cols))
print('前 12 个:', ['%04X'%c for c in list(cols)[:12]])
# 在调色板里找这些颜色
vals=[struct.unpack_from('<H',data,i*2)[0] for i in range(len(data)//2)]
print('调色板 u16 数:', len(vals))
idx={v:i for i,v in enumerate(vals)}
hit=[(i,idx[c]) for i,c in enumerate(sorted(cols)) if c in idx]
print('能在调色板找到的颜色数:', len(hit), '/', len(cols))
for c,i in hit[:16]: print('  颜色 %04X -> 调色板索引 %d (bank %d, 组内 %d)' % (c,i,i//16,i%16))