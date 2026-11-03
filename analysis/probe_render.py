import importlib.util, sys, json
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
def dec(a):
    return dc.unpack(rom, a-0x08000000)[0]
def render_tiles(data, path, width=16):
    n = len(data)//32
    if n == 0: return
    w = min(width, n); h = (n + w - 1)//w
    img = Image.new('L', (w*8, h*8)); px = img.load()
    for t in range(n):
        tx, ty = t % w, t // w
        for y in range(8):
            for x in range(8):
                b = data[t*32 + y*4 + x//2]
                v = (b >> 4) if (x & 1) else (b & 0xF)
                px[tx*8+x, ty*8+y] = v*17
    img.save(path); print(path, '%dx%d' % img.size)
def render_pal(data, path):
    n = len(data)//2
    w = 32; h = (n + w - 1)//w
    img = Image.new('RGB', (w*8, h*8)); px = img.load()
    for i in range(n):
        c = data[i*2] | (data[i*2+1] << 8)
        r = (c & 0x1F) << 3; g = ((c >> 5) & 0x1F) << 3; b = ((c >> 10) & 0x1F) << 3
        for y in range(8):
            for x in range(8):
                px[(i%w)*8+x, (i//w)*8+y] = (r, g, b)
    img.save(path); print(path, '%dx%d' % img.size)
for a in (0x084102D8, 0x084103AC, 0x084105B8):
    d = dec(a)
    render_pal(d, 'D:/Gba/analysis/out/pal_%08X.png' % a)
    render_tiles(d, 'D:/Gba/analysis/out/til_%08X.png' % a)
d = dec(0x08410798)
render_tiles(d, 'D:/Gba/analysis/out/til_08410798.png', 32)
d = dec(0x08413948)
render_tiles(d, 'D:/Gba/analysis/out/til_08413948.png', 32)