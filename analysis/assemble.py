from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
BASE = 0x082EF6D8
def piece(off, w, h):
    img = Image.new('L', (w, h), 0); px = img.load()
    tw, th = w//8, h//8
    for t in range(tw*th):
        tx, ty = t % tw, t // tw
        o = off + t*32
        for y in range(8):
            for x in range(8):
                b = rom[o+y*4+x//2]; v = (b>>4) if x&1 else (b&0xF)
                if v: px[tx*8+x, ty*8+y] = v*17
    return img
P = {'p1':(0x000,32,32), 'p2':(0x200,32,32), 'p3':(0x400,32,16), 'p4':(0x500,32,32), 'p5':(0x700,16,32)}
imgs = {k: piece(BASE+d-0x08000000, w, h) for k,(d,w,h) in P.items()}
def compose(pos, path, scale=3):
    W = max(x+imgs[k].width for k,(x,y) in pos.items())
    H = max(y+imgs[k].height for k,(x,y) in pos.items())
    c = Image.new('L', (W,H), 0)
    for k,(x,y) in pos.items():
        c.paste(imgs[k], (x,y), imgs[k])
    c = c.resize((W*scale,H*scale), Image.NEAREST)
    c.save(path); print(path, W, H)
compose({'p1':(0,0),'p2':(32,0),'p5':(64,0),'p4':(0,32),'p3':(32,32)}, 'D:/Gba/analysis/out/try_A.png')
compose({'p1':(0,0),'p2':(32,0),'p5':(64,0),'p4':(32,32),'p3':(0,32)}, 'D:/Gba/analysis/out/try_B.png')
compose({'p3':(0,0),'p1':(0,16),'p2':(32,16),'p5':(64,16),'p4':(16,48)}, 'D:/Gba/analysis/out/try_C.png')