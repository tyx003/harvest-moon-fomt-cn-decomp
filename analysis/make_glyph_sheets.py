"""把全部字模渲染成便于 OCR 的分块大图。

布局
----
每张图 10 列 × 20 行 = 200 个字形，按 index 顺序排列。
每个单元格 144×112 像素：字形 16×12 放大 8 倍（128×96），四周留 8px 空白，
并画 1px 浅灰网格线便于切分。

输出
----
analysis/glyphs/sheet_XX.png       XX = 00, 01, ...
analysis/glyphs/manifest.csv       每张图的 index 范围与网格参数
"""
import csv
import os
import struct
import zlib

ROM = r'D:\Gba\archive\HMCN.gba'
OUT = r'D:\Gba\analysis\glyphs'
BASE, PITCH, NG = 0x752E7C, 24, 6923

SCALE = 8
GW, GH = 16, 12
PAD = 8
CW = GW * SCALE + PAD * 2      # 144
CH = GH * SCALE + PAD * 2      # 112
COLS, ROWS = 10, 20
PER = COLS * ROWS              # 200

rom = open(ROM, 'rb').read()


def write_png(path, w, h, pix):
    raw = bytearray()
    for row in pix:
        raw.append(0)
        for v in row:
            raw += bytes((v, v, v))

    def chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data) & 0xffffffff)
    png = b'\x89PNG\r\n\x1a\n'
    png += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(bytes(raw), 9))
    png += chunk(b'IEND', b'')
    open(path, 'wb').write(png)


def main():
    os.makedirs(OUT, exist_ok=True)
    W, H = COLS * CW, ROWS * CH
    sheets = (NG + PER - 1) // PER
    manifest = []

    for s in range(sheets):
        pix = [[255] * W for _ in range(H)]
        # 网格线
        for c in range(COLS + 1):
            x = c * CW
            if x < W:
                for y in range(H):
                    pix[y][x] = 210
        for r in range(ROWS + 1):
            y = r * CH
            if y < H:
                for x in range(W):
                    pix[y][x] = 210

        base_idx = s * PER
        for k in range(PER):
            idx = base_idx + k
            if idx >= NG:
                break
            cx = (k % COLS) * CW + PAD
            cy = (k // COLS) * CH + PAD
            a = BASE + idx * PITCH
            for y in range(GH):
                v = (rom[a + y * 2] << 8) | rom[a + y * 2 + 1]
                for x in range(GW):
                    if (v >> (15 - x)) & 1:
                        for dy in range(SCALE):
                            row = pix[cy + y * SCALE + dy]
                            for dx in range(SCALE):
                                row[cx + x * SCALE + dx] = 0

        p = os.path.join(OUT, 'sheet_%02d.png' % s)
        write_png(p, W, H, pix)
        manifest.append((s, os.path.basename(p), base_idx, min(base_idx + PER - 1, NG - 1)))
        print('%s  index %d..%d' % (os.path.basename(p), base_idx, min(base_idx + PER - 1, NG - 1)))

    with open(os.path.join(OUT, 'manifest.csv'), 'w', encoding='utf-8', newline='') as f:
        w = csv.writer(f)
        w.writerow(['sheet', 'file', 'index_start', 'index_end', 'cols', 'rows', 'cell_w', 'cell_h', 'glyph_w', 'glyph_h', 'scale'])
        for s, fn, a, b in manifest:
            w.writerow([s, fn, a, b, COLS, ROWS, CW, CH, GW, GH, SCALE])

    print('\n共 %d 张，每张 %d×%d，单元 %d×%d' % (sheets, W, H, CW, CH))
    print('manifest ->', os.path.join(OUT, 'manifest.csv'))


if __name__ == '__main__':
    main()
