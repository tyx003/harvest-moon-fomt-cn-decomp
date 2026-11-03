import json
from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
vram = open('D:/Gba/mGBA-0.10.3-win64/爱丽 0x6','rb').read()
pal = {int(k): tuple(v) for k,v in json.load(open('D:/Gba/analysis/out/thomas_pal.json')).items()}
# 先用 VRAM 直接拼（确认布局），再用 ROM 找源数据
entries = [(39,72,32,32,0x180),(15,24,32,16,0x190),(47,24,16,16,0x198),(15,72,16,32,0x19C),(31,72,8,16,0x1A4),(15,40,32,32,0x1A8),(47,40,16,32,0x1B8),(63,56,8,8,0x1C0)]
X0,Y0 = 15,24
W,H = 72-15, 104-24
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
img.save('D:/Gba/analysis/out/elli_vram.png'); print(img.size)