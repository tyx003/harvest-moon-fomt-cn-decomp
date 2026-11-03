import importlib.util, sys, json
from PIL import Image, ImageDraw
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json')); blocks.sort()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def bgr(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
pals=[a for a,s,f in blocks if s==0x1E0]
pal = dec(pals[0])
def strip(data, w, path, scale=2):
    n=len(data)//32; h=(n+w-1)//w
    cw, ch = w*8, h*8
    img=Image.new('RGB',(cw*15+15*2, ch+12),(0,0,0)); d=ImageDraw.Draw(img)
    for bank in range(15):
        ox=bank*(cw+2)
        d.text((ox+2,1), str(bank), fill=(255,255,0))
        for t in range(n):
            tx,ty=t%w,t//w
            for y in range(8):
                for x in range(8):
                    b=data[t*32+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                    if v==0: continue
                    idx=bank*16+v
                    if idx*2+1<len(pal):
                        c=pal[idx*2]|(pal[idx*2+1]<<8)
                        img.putpixel((ox+tx*8+x, 12+ty*8+y), bgr(c))
    img=img.resize((img.width*scale,img.height*scale),Image.NEAREST)
    img.save(path); print(path, img.size)
strip(dec(0x084D096C), 8, 'D:/Gba/analysis/out/banks_084D096C.png')
strip(dec(0x084D0D48), 8, 'D:/Gba/analysis/out/banks_084D0D48.png')