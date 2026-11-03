import struct, collections
from PIL import Image
d=open('D:/Gba/mGBA-0.10.3-win64/OBJ.pal','rb').read()[24:]
def rgb(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
vals_le=[struct.unpack_from('<H',d,i*2)[0] for i in range(256)]
vals_be=[struct.unpack_from('>H',d,i*2)[0] for i in range(256)]
print('LE bank14:', [rgb(c) for c in vals_le[14*16:14*16+8]])
print('BE bank14:', [rgb(c) for c in vals_be[14*16:14*16+8]])
print('LE bank13:', [rgb(c) for c in vals_le[13*16:13*16+8]])

imgs=[r'C:/Users/Administrator/.dsh/attachments/v1/objects/54/541258fe448c0022a96f870fb8f8eff2c81caecc04bf758c51861d5b50f80c15',
      r'C:/Users/Administrator/.dsh/attachments/v1/objects/5b/5b9abc58bafb2609181ba407e6d9f71b7a088f4fe8dda02b780f4bf552d0bb6c',
      r'C:/Users/Administrator/.dsh/attachments/v1/objects/90/907a53149a40b41d704c424b81a7273c33a64e0a8e4fd14c65eebf09eef93b67',
      r'C:/Users/Administrator/.dsh/attachments/v1/objects/d4/d44573be774778a586031bfd9a11582dfc5a1a2df51c1df776ca07eb2d9d6b6d',
      r'C:/Users/Administrator/.dsh/attachments/v1/objects/fa/fa3af6431867cf196325327df4eb24a4bd9c00c8ba80d73ecd95f33f7ccceccf']
cnt=collections.Counter()
for p in imgs:
    im=Image.open(p).convert('RGB')
    for px in im.getdata(): cnt[px]+=1
print()
print('图里最常见颜色 (RGB, 次数):')
for c,n in cnt.most_common(14): print('  ', c, n)