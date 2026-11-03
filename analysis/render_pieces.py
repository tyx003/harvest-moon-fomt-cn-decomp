from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
BASE = 0x082EF6D8  # 托马斯
pieces = [('p1', 0x000, 32, 32), ('p2', 0x200, 32, 32), ('p3', 0x400, 32, 16), ('p4', 0x500, 32, 32), ('p5', 0x700, 16, 32)]
def render(off, w, h):
    img = Image.new('L', (w, h), 0); px = img.load()
    tw, th = w//8, h//8
    for t in range(tw*th):
        tx, ty = t % tw, t // tw
        o = off + t*32
        for y in range(8):
            for x in range(8):
                b = rom[o+y*4+x//2]; v = (b>>4) if x&1 else (b&0xF)
                px[tx*8+x, ty*8+y] = v*17
    return img
S = 3
sheet = Image.new('RGB', (5*(32*S+8), 32*S+16), (30,30,30))
dr = ImageDraw.Draw(sheet)
x = 0
for name, d, w, h in pieces:
    im = render(BASE + d - 0x08000000, w, h).convert('RGB')
    im = im.resize((w*S, h*S), Image.NEAREST)
    sheet.paste(im, (x, 14))
    dr.text((x+2,1), '%s %dx%d' % (name,w,h), fill=(255,255,0))
    x += 32*S+8
sheet.save('D:/Gba/analysis/out/pieces.png'); print(sheet.size)