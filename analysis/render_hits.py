from PIL import Image
rom=open('D:/Gba/HMCN.gba','rb').read()
def render(off, tiles, w, path, scale=3):
    h=(tiles+w-1)//w
    img=Image.new('L',(w*8,h*8)); px=img.load()
    for t in range(tiles):
        tx,ty=t%w,t//w
        for y in range(8):
            for x in range(8):
                b=rom[off+t*32+y*4+x//2]
                v=(b>>4) if x&1 else (b&0xF)
                px[tx*8+x,ty*8+y]=v*17
    img=img.resize((img.width*scale,img.height*scale),Image.NEAREST)
    img.save(path); print(path, img.size)
for a in (0x082C99E8, 0x082D36DC, 0x082EFDD8):
    render(a-0x08000000, 64, 8, 'D:/Gba/analysis/out/hit_%08X.png' % a)