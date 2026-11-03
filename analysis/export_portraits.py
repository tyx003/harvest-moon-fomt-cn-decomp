#!/usr/bin/env python3
"""立绘导出工具 —— 完全基于 ROM 静态数据

ROM 结构（HMCN.gba）:
  主表 0x082B3AE0:
    +0  u16 count0=184   block0 0x082B3AE4 (4B/项)   名字/索引
    ... u16 count1=184   block1 0x082B3DC8 (16B/项)  立绘记录  <-- 核心
    ... u16 count2=1037  block2 0x082B494C (8B/项)   精灵表(布局)
    ... u16 count3=11586 block3 0x082B69B8 (32B/项)  图块(4bpp)
    ... u16 count4=52    block4 0x083111FC (32B/项)  调色板

  立绘记录 (block1, 16 字节):
    +0  u16 ?
    +2  u16 精灵表条目索引  -> 0x082B494C + idx*8
    +4  u16 tile 个数
    +6  u16 tile 起始索引   -> 0x082B69B8 + idx*32
    +8  u16 ?
    +A  u16 调色板索引      -> 0x083111FC + idx*32

  精灵表项 (8 字节):
    +0 u16  dy(bit0-7 有符号) | A(bit14-15)
    +2 u16  dx(bit0-8 有符号9位) | B(bit14-15)
    +4 u16  tile 偏移（相对该立绘起点）
    +6 u16  0

  尺寸: A==0 -> 8<<B 的正方形; 否则 p=((B+1)>>1)+1, r2=8<<p,
        r0=(B==1?8:r2>>1), A==1 -> h=r0,w=r2; A==2 -> h=r2,w=r0

用法: python export_portraits.py [输出目录]
"""
import struct, os, sys, json
from PIL import Image

ROM_PATH = 'D:/Gba/HMCN.gba'
OUT_DEFAULT = 'D:/Gba/analysis/out/portraits'

B1     = 0x082B3DC8
LISTS  = 0x082B494C
TILES  = 0x082B69B8
PALS   = 0x083111FC
N_CHAR = 184

rom = open(ROM_PATH, 'rb').read()

def u16(a): return struct.unpack_from('<H', rom, a - 0x08000000)[0]
def u32(a): return struct.unpack_from('<I', rom, a - 0x08000000)[0]

def record(pid):
    a = B1 + pid*16
    return dict(list_ent=u16(a+2), ntiles=u16(a+4), tile0=u16(a+6), pal=u16(a+10))

def s8(v): return v-256 if v>=128 else v
def s9(v): return v-512 if v>=256 else v

def decode_piece(f1, f2, off):
    A = f1 >> 14; B = f2 >> 14
    if A == 0:
        w = h = 8 << B
    else:
        p = ((B+1) >> 1) + 1
        r2 = 8 << p
        r0 = 8 if B == 1 else (r2 >> 1)
        if A == 1: h, w = r0, r2
        else:      h, w = r2, r0
    return s9(f2 & 0x1FF), s8(f1 & 0xFF), w, h, off

def read_list(entry_index):
    a = LISTS + entry_index*8
    out = []
    while len(out) < 32:
        f1, f2, off, f4 = struct.unpack_from('<4H', rom, a - 0x08000000 + len(out)*8)
        if f4 != 0: break
        dx, dy, w, h, o = decode_piece(f1, f2, off)
        if w not in (8,16,32,64) or h not in (8,16,32,64): break
        if out and off <= out[-1][2]: break
        out.append((f1, f2, off))
    return [decode_piece(f1,f2,off) for f1,f2,off in out]

def palette(idx):
    a = PALS + idx*0x20
    vals = [u16(a + i*2) for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    return {i: rgb(vals[i]) for i in range(16)}

def render(pid):
    r = record(pid)
    pieces = read_list(r['list_ent'])
    if not pieces: return None, r
    x0 = min(p[0] for p in pieces); y0 = min(p[1] for p in pieces)
    W = max(p[0]+p[2] for p in pieces) - x0
    H = max(p[1]+p[3] for p in pieces) - y0
    P = palette(r['pal'])
    addr = TILES + r['tile0']*32
    img = Image.new('RGB', (W, H), (0, 255, 0))
    px = img.load()
    for (dx, dy, w, h, ofs) in pieces:
        tw, th = w//8, h//8
        for t in range(tw*th):
            tx, ty = t % tw, t // tw
            o = addr + (ofs+t)*32 - 0x08000000
            if o < 0 or o+32 > len(rom): continue
            for y in range(8):
                for x in range(8):
                    b = rom[o + y*4 + x//2]
                    v = (b >> 4) if x & 1 else (b & 0xF)
                    if v == 0: continue
                    X = dx - x0 + tx*8 + x
                    Y = dy - y0 + ty*8 + y
                    if 0 <= X < W and 0 <= Y < H:
                        px[X, Y] = P[v]
    return img, r

def main():
    out = sys.argv[1] if len(sys.argv) > 1 else OUT_DEFAULT
    os.makedirs(out, exist_ok=True)
    manifest = []
    ok = 0
    for pid in range(N_CHAR):
        img, r = render(pid)
        if img is None:
            manifest.append(dict(id=pid, error='empty'))
            continue
        path = os.path.join(out, 'portrait_%03d.png' % pid)
        img.resize((img.width*3, img.height*3), Image.NEAREST).save(path)
        manifest.append(dict(id=pid, list_ent=r['list_ent'], tile0=r['tile0'],
                             ntiles=r['ntiles'], pal=r['pal'],
                             w=img.width, h=img.height, file=os.path.basename(path)))
        ok += 1
    with open(os.path.join(out, 'manifest.json'), 'w') as f:
        json.dump(manifest, f, indent=1)
    print('导出 %d / %d 张 -> %s' % (ok, N_CHAR, out))

if __name__ == '__main__':
    main()