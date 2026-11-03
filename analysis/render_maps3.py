import importlib.util, sys, struct, os
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def rec(n):
    o = 0x105A24 + n*0x28
    p = [struct.unpack_from('<I',rom,o+k*4)[0] for k in range(8)]
    w,h = struct.unpack_from('<HH',rom,o+0x20)
    return p,w,h
def bgr(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
def composite(n, path):
    p,w,h = rec(n)
    tiles = dec(p[0]); pal = dec(p[1])
    img = Image.new('RGB',(w*8,h*8),(0,0,0)); px=img.load()
    for layer in range(3):
        m = dec(p[3+layer])
        for ty in range(h):
            for tx in range(w):
                e = struct.unpack_from('<H', m, (ty*w+tx)*2)[0]
                ti = e & 0x3FF; hf=(e>>10)&1; vf=(e>>11)&1; bank=(e>>12)&0xF
                if layer>0 and ti==0: continue
                for y in range(8):
                    for x in range(8):
                        sx = 7-x if hf else x; sy = 7-y if vf else y
                        b = tiles[ti*32 + sy*4 + sx//2]
                        v = (b>>4) if (sx&1) else (b&0xF)
                        if layer>0 and v==0: continue
                        idx = bank*16+v
                        if idx*2+1 < len(pal):
                            c = pal[idx*2] | (pal[idx*2+1]<<8)
                            px[tx*8+x, ty*8+y] = bgr(c)
    img.save(path); print(path, img.size)
os.makedirs('D:/Gba/analysis/out/maps', exist_ok=True)
for n in (14, 18, 25, 29): composite(n, 'D:/Gba/analysis/out/maps/rec%d_all.png' % n)