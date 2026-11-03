import json
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
pal = {int(k): tuple(v) for k,v in json.load(open('D:/Gba/analysis/out/thomas_pal.json')).items()}
BASE, STRIDE = 0x082C86D8, 0x800
parts = [(0,48,32,32,0), (32,48,32,32,16), (16,0,32,16,32), (8,16,32,32,40), (40,16,16,32,56)]
W, H = 56, 80
def portrait(idx):
    img = Image.new('RGB', (W,H), (0,255,0)); px = img.load()
    base = BASE + idx*STRIDE
    for (ox, oy, w, h, tofs) in parts:
        tw, th = w//8, h//8
        for t in range(tw*th):
            tx, ty = t % tw, t // tw
            o = base + (tofs+t)*32 - 0x08000000
            for y in range(8):
                for x in range(8):
                    b = rom[o+y*4+x//2]; v = (b>>4) if x&1 else (b&0xF)
                    if v == 0: continue
                    dx = ox+tx*8+x; dy = oy+ty*8+y
                    if 0 <= dx < W and 0 <= dy < H: px[dx,dy] = pal.get(v,(255,0,255))
    return img
S=2; COLS=6; ROWS=2
sheet = Image.new('RGB',(COLS*W*S, ROWS*(H*S+12)),(0,0,0))
dr = ImageDraw.Draw(sheet)
for i in range(COLS*ROWS):
    idx = 70+i
    im = portrait(idx).resize((W*S,H*S), Image.NEAREST)
    x=(i%COLS)*W*S; y=(i//COLS)*(H*S+12)
    sheet.paste(im,(x,y+12)); dr.text((x+2,y),'idx %d'%idx,fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/portraits_color.png'); print(sheet.size)