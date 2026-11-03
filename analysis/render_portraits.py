from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
BASE = 0x082C86D8; STRIDE = 0x800
def render(n, scale=2):
    o = BASE + n*STRIDE - 0x08000000
    img = Image.new('L',(64,64),0); px = img.load()
    for t in range(64):
        tx,ty = t%8, t//8
        for y in range(8):
            for x in range(8):
                b = rom[o+t*32+y*4+x//2]
                v = (b>>4) if x&1 else (b&0xF)
                px[tx*8+x, ty*8+y] = v*17
    return img.resize((64*scale,64*scale), Image.NEAREST)
COLS=6; ROWS=3; S=2; LBL=12
sheet = Image.new('RGB',(COLS*64*S, ROWS*(64*S+LBL)),(0,0,0))
dr = ImageDraw.Draw(sheet)
for i in range(COLS*ROWS):
    n = 70 + i
    im = render(n, S)
    x = (i%COLS)*64*S; y = (i//COLS)*(64*S+LBL)
    sheet.paste(im, (x, y+LBL))
    dr.text((x+2,y), 'idx %d' % n, fill=(255,255,0))
sheet.save('D:/Gba/analysis/out/portraits.png'); print(sheet.size)