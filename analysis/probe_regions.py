from PIL import Image
rom = open('D:/Gba/HMCN.gba','rb').read()
def render(off, n, w, path, scale=2):
    tiles=max(1,n//32)
    h=(tiles+w-1)//w
    img=Image.new('L',(w*8,h*8)); px=img.load()
    for t in range(tiles):
        tx,ty=t%w,t//w
        base=off+t*32
        if base+32>len(rom): break
        for y in range(8):
            for x in range(8):
                b=rom[base+y*4+x//2]
                v=(b>>4) if x&1 else (b&0xF)
                px[tx*8+x,ty*8+y]=v*17
    img=img.resize((img.width*scale,img.height*scale),Image.NEAREST)
    img.save(path); print(path, img.size)
render(0x7515A8, 0x18D4, 16, 'D:/Gba/analysis/out/reg_7515A8.png')
render(0x77F4C0, 0x998, 16, 'D:/Gba/analysis/out/reg_77F4C0.png')
render(0x08120000, 0x4000, 32, 'D:/Gba/analysis/out/reg_120000.png')