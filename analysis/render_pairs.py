import importlib.util, sys, json
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
blocks.sort()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def bgr(c):
    return ((c & 0x1F) << 3, ((c >> 5) & 0x1F) << 3, ((c >> 10) & 0x1F) << 3)
pals = {a: dec(a) for a,s,f in blocks if s == 0x1E0}
tsets = [a for a,s,f in blocks if s == 0x8000]
def pick_bank(data, pal):
    best, bestscore = 0, -1
    for bank in range(15):
        score = 0
        for t in range(min(len(data)//32, 1024)):
            for i in range(32):
                b = data[t*32+i]
                for v in (b & 0xF, b >> 4):
                    if v and (bank*16+v) < len(pal)//2: score += 1
        # 简化的评分：统计非零像素（不同 bank 结果相同），改为检查颜色多样性
        break
    return 0
def render(data, pal, bank, path, tw=32):
    n = len(data)//32; th = (n + tw - 1)//tw
    img = Image.new('RGB', (tw*8, th*8)); px = img.load()
    for t in range(n):
        tx, ty = t % tw, t // tw
        for y in range(8):
            for x in range(8):
                b = data[t*32 + y*4 + x//2]
                v = (b >> 4) if (x & 1) else (b & 0xF)
                idx = bank*16 + v
                c = pal[idx*2] | (pal[idx*2+1] << 8) if idx*2+1 < len(pal) else 0
                px[tx*8+x, ty*8+y] = bgr(c)
    img = img.resize((img.width*2, img.height*2), Image.NEAREST)
    img.save(path); return img.size
out = []
for ts in tsets[:4]:
    following = [a for a in pals if a > ts]
    pal_addr = min(following) if following else None
    data = dec(ts)
    path = 'D:/Gba/analysis/out/ts_%08X.png' % ts
    size = render(data, pals[pal_addr], 0, path) if pal_addr else None
    out.append((ts, pal_addr, size))
for ts, p, s in out: print('tileset 0x%08X + palette %s -> %s' % (ts, hex(p) if p else '-', s))