import json
from PIL import Image
vram = open('D:/Gba/mGBA-0.10.3-win64/爱丽 0x6','rb').read()
pal = {int(k): tuple(v) for k,v in json.load(open('D:/Gba/analysis/out/thomas_pal.json')).items()}
pal[15] = (255,255,255)
# shape/size 表: shape0=方形 (8,16,32,64), shape1=横 (16x8,32x8,32x16,64x32), shape2=竖 (8x16,8x32,16x32,32x64)
SIZES = {0:[(8,8),(16,16),(32,32),(64,64)], 1:[(16,8),(32,8),(32,16),(64,32)], 2:[(8,16),(8,32),(16,32),(32,64)]}
# 从 OAM dump 直接解析，保证不再手工填表
oam = open('D:/Gba/mGBA-0.10.3-win64/爱丽0x7','rb').read()
import struct
entries = []
for i in range(0, 128):
    a0,a1,a2,a3 = struct.unpack_from('<HHHH', oam, i*8)
    paln = (a2>>12)&0xF
    if paln != 14: continue
    shape = (a0>>14)&3; size = (a1>>14)&3
    if shape == 3: continue
    w,h = SIZES[shape][size]
    entries.append((a1&0x1FF, a0&0xFF, w, h, a2&0x3FF))
print('palette14 条目:', len(entries))
for e in entries: print('  x=%3d y=%3d %dx%d tile=0x%03X' % e)
X0 = min(e[0] for e in entries); Y0 = min(e[1] for e in entries)
W = max(e[0]+e[2] for e in entries) - X0; H = max(e[1]+e[3] for e in entries) - Y0
print('canvas', W, H)
objs = vram[0x10000:0x18000]
img = Image.new('RGB',(W,H),(0,255,0)); px = img.load()
for (sx,sy,w,h,tile) in entries:
    tw,th = w//8, h//8
    for t in range(tw*th):
        tx,ty = t%tw, t//tw
        o = (tile+t)*32
        for y in range(8):
            for x in range(8):
                b = objs[o+y*4+x//2]; v = (b>>4) if x&1 else (b&0xF)
                if v==0: continue
                dx,dy = sx-X0+tx*8+x, sy-Y0+ty*8+y
                if 0<=dx<W and 0<=dy<H: px[dx,dy] = pal.get(v,(255,0,255))
img = img.resize((W*5,H*5), Image.NEAREST)
img.save('D:/Gba/analysis/out/elli_fixed.png'); print('saved', img.size)