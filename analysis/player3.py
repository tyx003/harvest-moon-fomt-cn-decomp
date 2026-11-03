
import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
mem = open('D:/Gba/mGBA-0.10.3-win64/0x05~0x07','rb').read()
palBase = 0x05000200 - 0x05000000
def color(pi, ci):
    c = struct.unpack_from('<H', mem, palBase + pi*32 + ci*2)[0]
    return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
layout = [(0,0,16,16,64),(16,0,8,16,68),(0,16,16,16,70),(16,16,8,16,74),(0,32,16,8,76),(16,32,8,8,64)]
def render(src, palette=0):
    off = src - 0x08000000
    W,H = 24,40
    img = Image.new('RGB',(W,H),(0,0,0)); px = img.load()
    for (dx,dy,w,h,t) in layout:
        tw,th = w//8, h//8
        for k in range(tw*th):
            tx,ty = k%tw, k//tw
            tb = off + ((t-64)+k)*32
            if tb+32 > len(rom): continue
            for y in range(8):
                for x in range(8):
                    b = rom[tb+y*4+(x>>1)]
                    v = (b>>4) if (x&1) else (b&0xF)
                    if v==0: continue
                    X = dx+tx*8+x; Y = dy+ty*8+y
                    if X<W and Y<H: px[X,Y]=color(palette,v)
    return img
frames = [(0x08350278,'0x8350278'),(0x083592B8,'0x83592B8'),(0x083756B8,'0x83756B8')]
scale=5
W = len(frames)*(24*scale+20)+20; H = 40*scale+50
canvas = Image.new('RGB',(W,H),(30,30,30)); dr = ImageDraw.Draw(canvas)
for i,(src,label) in enumerate(frames):
    im = render(src)
    big = im.resize((24*scale,40*scale), Image.NEAREST)
    x = 20+i*(24*scale+20)
    canvas.paste(big,(x,10))
    dr.text((x, 40*scale+18), label, fill=(230,230,120))
canvas.save('D:/Gba/analysis/player_3frames.png')
print('saved', canvas.size)
