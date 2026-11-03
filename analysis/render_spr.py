import importlib.util, sys, struct
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def bgr(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
TILES = dec(0x08417530)   # 前一条地图记录的 tileset
PAL   = dec(0x08418DE8)   # 前一条地图记录的调色板
def render(rec_addr, path, tiles, pal):
    o = rec_addr-0x08000000
    dim = struct.unpack_from('<I',rom,o)[0]
    w = dim & 0xFF; h = (dim >> 8) & 0xFF
    p0, p1 = struct.unpack_from('<II',rom,o+4)
    print('rec 0x%08X  %dx%d  p0=0x%08X p1=0x%08X' % (rec_addr,w,h,p0,p1))
    arr = rom[p0-0x08000000 : p0-0x08000000 + w*h*2]
    img = Image.new('RGB',(w*8,h*8),(0,0,0)); px=img.load()
    for ty in range(h):
        for tx in range(w):
            e = struct.unpack_from('<H', arr, (ty*w+tx)*2)[0]
            ti = e & 0x3FF; hf=(e>>10)&1; vf=(e>>11)&1; bank=(e>>12)&0xF
            if ti == 0: continue
            for y in range(8):
                for x in range(8):
                    sx = 7-x if hf else x; sy = 7-y if vf else y
                    b = tiles[ti*32 + sy*4 + sx//2]
                    v = (b>>4) if (sx&1) else (b&0xF)
                    idx = bank*16+v
                    if idx*2+1 < len(pal):
                        c = pal[idx*2] | (pal[idx*2+1]<<8)
                        px[tx*8+x, ty*8+y] = bgr(c)
    img = img.resize((img.width*3, img.height*3), Image.NEAREST)
    img.save(path); print('  ->', path, img.size)
render(0x08106474, 'D:/Gba/analysis/out/spr_1.png', TILES, PAL)
render(0x081064A4, 'D:/Gba/analysis/out/spr_2.png', TILES, PAL)