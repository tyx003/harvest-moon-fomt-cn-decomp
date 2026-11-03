from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
def render4(off, w, h, out, bpp=4):
    img = Image.new('L', (w*8, h*8)); px = img.load()
    tsz = 32 if bpp==4 else 64
    for ty in range(h):
        for tx in range(w):
            t = off + (ty*w+tx)*tsz
            if t+tsz > len(rom): break
            for y in range(8):
                for x in range(8):
                    if bpp==4:
                        b = rom[t+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF); px[tx*8+x,ty*8+y]=v*17
                    else:
                        px[tx*8+x,ty*8+y]=rom[t+y*8+x]
    img.save(out); print(out)
render4(0x120000, 32, 32, 'D:/Gba/analysis/out/gfx_120000.png')
render4(0x0F0000, 32, 32, 'D:/Gba/analysis/out/gfx_0F0000_big.png')
render4(0x110000, 32, 32, 'D:/Gba/analysis/out/gfx_110000.png')