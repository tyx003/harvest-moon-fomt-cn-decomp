import importlib.util, sys
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def render(data, w, path):
    n = len(data)*2; h = n//w
    img = Image.new('L',(w,h)); px=img.load()
    for y in range(h):
        for x in range(w):
            b = data[y*(w//2) + (x//2)]
            v = (b>>4) if (x&1) else (b&0xF)
            px[x,y] = v*17
    img.save(path); print(path, img.size)
for a,w in ((0x084C20B0,128),(0x084BEE84,64),(0x084BFBCC,64),(0x084D556C,64),(0x084B5384,64)):
    render(dec(a), w, 'D:/Gba/analysis/out/cand_%08X.png' % a)