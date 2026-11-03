import importlib.util, sys, json
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
b = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def render(data, path, w=32):
    n = len(data)//32
    if not n: return None
    w = min(w, n); h=(n+w-1)//w
    img = Image.new('L',(w*8,h*8)); px=img.load()
    for t in range(n):
        tx,ty=t%w,t//w
        for y in range(8):
            for x in range(8):
                bb=data[t*32+y*4+x//2]
                v=(bb>>4) if x&1 else (bb&0xF)
                px[tx*8+x,ty*8+y]=v*17
    img.save(path); return img.size
# 挑大块（可能是整图/立绘）
big = sorted([x for x in b if 0x08400000 <= x[0] < 0x084E0000 and x[1] >= 0x2000], key=lambda x:-x[1])[:8]
for a,s,f in big:
    d = dec(a)
    r = render(d, 'D:/Gba/analysis/out/big_%08X.png' % a, 32)
    print('0x%08X size 0x%X fmt %s -> %s' % (a, s, f, r))