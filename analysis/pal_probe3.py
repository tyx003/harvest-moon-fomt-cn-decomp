import struct, collections
from PIL import Image
d=open('D:/Gba/mGBA-0.10.3-win64/OBJ.pal','rb').read()[24:]
def exp(v):  # 5bit -> 8bit 模拟 mGBA 显示
    return (v<<3)|(v>>2)
def rgb(c): return (exp(c&0x1F), exp((c>>5)&0x1F), exp((c>>10)&0x1F))
imgs=[r'C:/Users/Administrator/.dsh/attachments/v1/objects/54/541258fe448c0022a96f870fb8f8eff2c81caecc04bf758c51861d5b50f80c15',
      r'C:/Users/Administrator/.dsh/attachments/v1/objects/5b/5b9abc58bafb2609181ba407e6d9f71b7a088f4fe8dda02b780f4bf552d0bb6c',
      r'C:/Users/Administrator/.dsh/attachments/v1/objects/90/907a53149a40b41d704c424b81a7273c33a64e0a8e4fd14c65eebf09eef93b67',
      r'C:/Users/Administrator/.dsh/attachments/v1/objects/d4/d44573be774778a586031bfd9a11582dfc5a1a2df51c1df776ca07eb2d9d6b6d',
      r'C:/Users/Administrator/.dsh/attachments/v1/objects/fa/fa3af6431867cf196325327df4eb24a4bd9c00c8ba80d73ecd95f33f7ccceccf']
cnt=collections.Counter()
for p in imgs:
    im=Image.open(p).convert('RGB')
    for px in im.getdata():
        if px==(0,255,0): continue   # 绿色=背景
        cnt[px]+=1
cols=[c for c,n in cnt.most_common(16)]
print('有效颜色:', cols[:10])
for endian in ('<','>'):
    vals=[struct.unpack_from(endian+'H',d,i*2)[0] for i in range(256)]
    best=None
    for bank in range(16):
        pal=[rgb(vals[bank*16+i]) for i in range(16)]
        hit=sum(1 for c in cols if c in pal)
        if best is None or hit>best[1]: best=(bank,hit)
    print('字节序', endian, '最佳 bank', best)
    bank=best[0]
    print('   bank%d:' % bank, [rgb(vals[bank*16+i]) for i in range(8)])