import importlib.util, sys, struct, json, os
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
def dec(a):
    return dc.unpack(rom, a-0x08000000)[0]
def rec(n):
    o = 0x105A24 + n*0x28
    p = [struct.unpack_from('<I',rom,o+k*4)[0] for k in range(8)]
    w,h = struct.unpack_from('<HH',rom,o+0x20)
    return p, w, h
def bgr(c): return ((c & 0x1F) << 3, ((c >> 5) & 0x1F) << 3, ((c >> 10) & 0x1F) << 3)
def render_map(n, layer, path, scale=1):
    p,w,h = rec(n)
    tiles = dec(p[0]); pal = dec(p[1] if layer==0 else p[2])
    m = dec(p[3+layer])
    img = Image.new('RGB',(w*8,h*8)); px=img.load()
    for ty in range(h):
        for tx in range(w):
            e = struct.unpack_from('<H', m, (ty*w+tx)*2)[0]
            ti = e & 0x3FF; hf = (e>>10)&1; vf = (e>>11)&1; bank=(e>>12)&0xF
            base = ti*32
            for y in range(8):
                for x in range(8):
                    sx = 7-x if hf else x; sy = 7-y if vf else y
                    b = tiles[base + sy*4 + sx//2]
                    v = (b >> 4) if (sx & 1) else (b & 0xF)
                    idx = bank*16 + v
                    if idx*2+1 < len(pal):
                        c = pal[idx*2] | (pal[idx*2+1]<<8)
                        px[tx*8+x, ty*8+y] = bgr(c)
    if scale != 1: img = img.resize((img.width*scale, img.height*scale), Image.NEAREST)
    img.save(path); print(path, img.size)
os.makedirs('D:/Gba/analysis/out/maps', exist_ok=True)
render_map(0, 0, 'D:/Gba/analysis/out/maps/rec0_L0.png')
render_map(0, 1, 'D:/Gba/analysis/out/maps/rec0_L1.png')
render_map(2, 0, 'D:/Gba/analysis/out/maps/rec2_L0.png')
for n in range(4):
    p,w,h = rec(n)
    print('rec%d %dx%d tiles=%08X pal=%08X map0=%08X' % (n,w,h,p[0],p[1],p[3]))