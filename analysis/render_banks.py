import importlib.util, sys, json
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json')); blocks.sort()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def bgr(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
pals=[(a,s) for a,s,f in blocks if s==0x1E0]
targets=[0x084D096C,0x084D0D48,0x084D0F64,0x084D1058]
pal = dec(0x08404D80 if False else pals[0][0])
def render_all_banks(data, w, path):
    n=len(data)//32; h=(n+w-1)//w
    img=Image.new('RGB',(w*8, h*8*15),(24,24,24)); px=img.load()
    for bank in range(15):
        for t in range(n):
            tx,ty=t%w,t//w
            for y in range(8):
                for x in range(8):
                    b=data[t*32+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                    if v==0: continue
                    idx=bank*16+v
                    if idx*2+1<len(pal):
                        c=pal[idx*2]|(pal[idx*2+1]<<8)
                        px[tx*8+x, (bank*h+ty)*8+y]=bgr(c)
    img.save(path); print(path, img.size)
for a in targets[:2]:
    render_all_banks(dec(a), 8, 'D:/Gba/analysis/out/bank15_%08X.png' % a)