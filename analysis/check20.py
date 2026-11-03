from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
BASE, STRIDE = 0x082C86D8, 0x800
parts = [(0,48,32,32,0), (32,48,32,32,16), (16,0,32,16,32), (8,16,32,32,40), (40,16,16,32,56)]
W,H = 56,80
def portrait(idx):
    img = Image.new('L',(W,H),0); px = img.load()
    base = BASE + idx*STRIDE
    for (ox,oy,w,h,tofs) in parts:
        tw,th = w//8, h//8
        for t in range(tw*th):
            tx,ty = t%tw, t//tw
            o = base + (tofs+t)*32 - 0x08000000
            for y in range(8):
                for x in range(8):
                    b = rom[o+y*4+x//2]; v = (b>>4) if x&1 else (b&0xF)
                    dx,dy = ox+tx*8+x, oy+ty*8+y
                    if 0<=dx<W and 0<=dy<H: px[dx,dy] = v*17
    return img
im = Image.new('L',(3*W*4, H*4),0)
for i,idx in enumerate((19,20,21)):
    im.paste(portrait(idx).resize((W*4,H*4), Image.NEAREST), (i*W*4,0))
im.save('D:/Gba/analysis/out/idx20_gray.png'); print(im.size)