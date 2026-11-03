from PIL import Image
import collections
p=r'C:/Users/Administrator/.dsh/attachments/v1/objects/5b/5b9abc58bafb2609181ba407e6d9f71b7a088f4fe8dda02b780f4bf552d0bb6c'
im=Image.open(p)
print('mode',im.mode,'size',im.size)
im2=im.convert('RGBA'); px=im2.load()
c=collections.Counter(px[x,y] for y in range(im.size[1]) for x in range(im.size[0]))
print('top colors:', c.most_common(6))
# 前两个 8x8 tile 的掩码
for ty in range(2):
    for tx in range(2):
        print('tile',tx,ty)
        for y in range(8):
            print('   ', ''.join('#' if px[tx*8+x,ty*8+y][:3]!=(0,255,0) else '.' for x in range(8)))