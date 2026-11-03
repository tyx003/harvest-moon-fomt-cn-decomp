import importlib.util, sys
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def render(data, path, w):
    n=len(data)//32; h=(n+w-1)//w
    img=Image.new('L',(w*8,h*8)); px=img.load()
    for t in range(n):
        tx,ty=t%w,t//w
        for y in range(8):
            for x in range(8):
                bb=data[t*32+y*4+x//2]; v=(bb>>4) if x&1 else (bb&0xF)
                px[tx*8+x,ty*8+y]=v*17
    img.save(path); print(path, img.size)
for a,w in ((0x084D096C,8),(0x0844B91C,12),(0x08472C08,8),(0x08462394,10)):
    render(dec(a), 'D:/Gba/analysis/out/b_%08X.png' % a, w)