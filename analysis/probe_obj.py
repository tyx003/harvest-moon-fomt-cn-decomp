import importlib.util, sys, struct
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def bgr(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
def tiles_img(data, pal, w, path, scale=2):
    n=len(data)//32; h=(n+w-1)//w
    img=Image.new('RGB',(w*8,h*8),(20,20,20)); px=img.load()
    for t in range(n):
        tx,ty=t%w,t//w
        for y in range(8):
            for x in range(8):
                b=data[t*32+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v==0: continue
                c=pal[(v)*2] | (pal[(v)*2+1]<<8) if (v)*2+1<len(pal) else 0
                px[tx*8+x,ty*8+y]=bgr(c)
    img=img.resize((img.width*scale,img.height*scale),Image.NEAREST)
    img.save(path); print(path, img.size)
for a in (0x082AD394, 0x082AD72C, 0x082B0BC8):
    d = dec(a)
    print('0x%08X -> 0x%X bytes' % (a, len(d)))
    # 用最简单的 16 色板（取第一个 0x1E0 块）
    pal = dec(0x08404D80)
    tiles_img(d, pal, 16, 'D:/Gba/analysis/out/obj_%08X.png' % a)