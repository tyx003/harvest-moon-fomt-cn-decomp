import importlib.util, sys, struct, json
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json')); blocks.sort()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
pals = [(a,dec(a)) for a,s,f in blocks if s==0x1E0]
tsets = [a for a,s,f in blocks if s==0x8000]
o = 0x106474
dim = struct.unpack_from('<I',rom,o)[0]
w = dim & 0xFF; h = (dim>>8) & 0xFF
p0,p1 = struct.unpack_from('<II',rom,o+4)
arr = rom[p0-0x08000000:p0-0x08000000+w*h*2]
def score(tiles, pal):
    nz=0; tot=0
    for ty in range(h):
        for tx in range(w):
            e = struct.unpack_from('<H',arr,(ty*w+tx)*2)[0]
            ti = e & 0x3FF; bank=(e>>12)&0xF
            if ti*32+32 > len(tiles): return -1
            for i in range(32):
                b = tiles[ti*32+i]
                for v in (b&0xF, b>>4):
                    tot+=1
                    if v: nz+=1
    return nz/tot
best=[]
for t in tsets:
    td = dec(t)
    for pa, pd in pals:
        s = score(td, pd)
        if s>0: best.append((s,t,pa))
best.sort(reverse=True)
print('记录 0x08106474 (%dx%d) 最佳 tileset/palette 组合:' % (w,h))
for s,t,pa in best[:6]: print('  非零像素 %.2f  tiles=0x%08X pal=0x%08X' % (s,t,pa))