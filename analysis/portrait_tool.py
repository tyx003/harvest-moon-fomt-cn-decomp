#!/usr/bin/env python3
"""立绘（OBJ 精灵）通用渲染工具

用法:
  python portrait_tool.py <OAM dump> <VRAM dump> <输出.png> [选项]

选项:
  --pal-file <x.pal>   mGBA 导出的调色板（每色 4 字节 RGB+pad，256 色，取 bank14）
  --pal-rom  <addr>    直接用 ROM 里的 16 色调色板（默认 0x0831165C）
  --bank <n>           调色板组号（默认 14）

示例:
  python portrait_tool.py elli.oam elli.vram elli.png --pal-file '爱丽 pal.pal'
  python portrait_tool.py thomas.oam thomas.vram thomas.png
"""
import sys, struct, argparse
from PIL import Image

ROM_PATH = 'D:/Gba/HMCN.gba'
ROM_PAL_DEFAULT = 0x0831165C

SIZES = {0: [(8,8),(16,16),(32,32),(64,64)],
         1: [(16,8),(32,8),(32,16),(64,32)],
         2: [(8,16),(8,32),(16,32),(32,64)]}

def pal_from_rom(addr):
    rom = open(ROM_PATH,'rb').read()
    o = addr - 0x08000000
    vals = [struct.unpack_from('<H', rom, o+i*2)[0] for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    pal = {i: rgb(vals[i]) for i in range(16)}
    pal[0] = (0,255,0)
    return pal

def pal_from_file(path, bank):
    d = open(path,'rb').read()
    data = d[24:]                      # RIFF/PAL/data 头之后
    pal = {}
    for i in range(16):
        o = (bank*16+i)*4              # 每色 4 字节: R,G,B,pad
        pal[i] = (data[o], data[o+1], data[o+2])
    pal[0] = (0,255,0)
    return pal

def parse_oam(data, bank):
    out = []
    for i in range(len(data)//8):
        a0,a1,a2,a3 = struct.unpack_from('<HHHH', data, i*8)
        if ((a2>>12)&0xF) != bank: continue
        shape = (a0>>14)&3; size = (a1>>14)&3
        if shape == 3: continue
        w,h = SIZES[shape][size]
        out.append(dict(idx=i, x=a1&0x1FF, y=a0&0xFF, w=w, h=h,
                        tile=a2&0x3FF, hf=(a1>>12)&1, vf=(a1>>13)&1))
    return out

def cluster(entries, gap=32):
    n = len(entries)
    parent = list(range(n))
    def find(a):
        while parent[a] != a:
            parent[a] = parent[parent[a]]; a = parent[a]
        return a
    def union(a,b):
        ra, rb = find(a), find(b)
        if ra != rb: parent[rb] = ra
    for i in range(n):
        for j in range(i+1, n):
            a, b = entries[i], entries[j]
            if (a['x'] <= b['x']+b['w']+gap and b['x'] <= a['x']+a['w']+gap and
                a['y'] <= b['y']+b['h']+gap and b['y'] <= a['y']+a['h']+gap):
                union(i,j)
    groups = {}
    for i in range(n): groups.setdefault(find(i), []).append(entries[i])
    return max(groups.values(), key=len)

def render(entries, vram, pal, flip):
    X0 = min(e['x'] for e in entries); Y0 = min(e['y'] for e in entries)
    W = max(e['x']+e['w'] for e in entries) - X0
    H = max(e['y']+e['h'] for e in entries) - Y0
    objs = vram[0x10000:0x18000]
    img = Image.new('RGB',(W,H),(0,255,0)); px = img.load()
    for e in entries:
        tw, th = e['w']//8, e['h']//8
        for t in range(tw*th):
            tx, ty = t % tw, t // tw
            o = (e['tile']+t)*32
            if o+32 > len(objs): break
            for y in range(8):
                for x in range(8):
                    b = objs[o+y*4+x//2]
                    v = (b>>4) if x&1 else (b&0xF)
                    if v == 0: continue
                    sx = tx*8 + (7-x if (flip and e['hf']) else x)
                    sy = ty*8 + (7-y if (flip and e['vf']) else y)
                    dx = e['x']-X0+sx; dy = e['y']-Y0+sy
                    if 0<=dx<W and 0<=dy<H: px[dx,dy] = pal[v]
    return img

def main():
    ap = argparse.ArgumentParser(add_help=False)
    ap.add_argument('oam'); ap.add_argument('vram'); ap.add_argument('out')
    ap.add_argument('--pal-file'); ap.add_argument('--pal-rom', type=lambda s: int(s,0), default=None)
    ap.add_argument('--bank', type=int, default=14)
    ap.add_argument('--no-flip', action='store_true')
    ap.add_argument('-h','--help', action='store_true')
    a = ap.parse_args()
    if a.help: print(__doc__); return
    pal = pal_from_file(a.pal_file, a.bank) if a.pal_file else pal_from_rom(a.pal_rom or ROM_PAL_DEFAULT)
    entries = parse_oam(open(a.oam,'rb').read(), a.bank)
    print('sprites (palette %d): %d' % (a.bank, len(entries)))
    entries = cluster(entries)
    print('after clustering: %d' % len(entries))
    for e in entries:
        print('  entry %2d (%3d,%3d) %dx%d tile=0x%03X' % (e['idx'],e['x'],e['y'],e['w'],e['h'],e['tile']))
    img = render(entries, open(a.vram,'rb').read(), pal, not a.no_flip)
    img.resize((img.width*4, img.height*4), Image.NEAREST).save(a.out)
    print('saved', a.out, img.size)

if __name__ == '__main__':
    main()