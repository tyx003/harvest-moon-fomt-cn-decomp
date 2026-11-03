from PIL import Image
d = open('D:/Gba/HMCN.gba','rb').read()
def render(off, w, h, path, scale=3):
    img=Image.new('L',(w,h)); px=img.load()
    for y in range(h):
        for x in range(w):
            b=d[off+y*(w//2)+x//2]
            v=(b>>4) if x&1 else (b&0xF)
            px[x,y]=v*17
    img=img.resize((w*scale,h*scale),Image.NEAREST)
    img.save(path); print(path, img.size)
for off in (0x4B0000,0x4B0800,0x4AC000,0x4AF800):
    render(off, 64, 64, 'D:/Gba/analysis/out/face_%06X.png' % off)