import importlib.util, sys, json, os
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json')); blocks.sort()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def bgr(c): return ((c & 0x1F) << 3, ((c >> 5) & 0x1F) << 3, ((c >> 10) & 0x1F) << 3)
pals = [(a, dec(a)) for a,s,f in blocks if s == 0x1E0]
tsets = [a for a,s,f in blocks if s == 0x8000]
def render(data, pal, path, bank=0, tw=32, scale=2):
    n = len(data)//32; th = (n + tw - 1)//tw
    img = Image.new('RGB', (tw*8, th*8), (24,24,24)); px = img.load()
    for t in range(n):
        tx, ty = t % tw, t // tw
        for y in range(8):
            for x in range(8):
                b = data[t*32 + y*4 + x//2]
                v = (b >> 4) if (x & 1) else (b & 0xF)
                if v == 0: continue
                idx = bank*16 + v
                if idx*2+1 < len(pal):
                    c = pal[idx*2] | (pal[idx*2+1] << 8)
                    px[tx*8+x, ty*8+y] = bgr(c)
    img = img.resize((img.width*scale, img.height*scale), Image.NEAREST)
    img.save(path); return img.size
os.makedirs('D:/Gba/analysis/out/ts2', exist_ok=True)
for ts in tsets:
    after = [a for a,_ in pals if a > ts]
    pa = min(after) if after else pals[0][0]
    render(dec(ts), dict(pals)[pa], 'D:/Gba/analysis/out/ts2/%08X.png' % ts)
print('done', len(tsets))