"""导出全部 CN 汉字字模为单张 PNG + 拼版图，供人工/其它 AI 识别。"""
import os, csv
from PIL import Image, ImageDraw

ROM   = r'D:\Gba\HMCN.gba'
OUT   = r'D:\Gba\analysis\font_glyphs'
BASE  = 0x752E92
PITCH = 24
LAST  = 6920          # 闭区间：共 6921 个
SCALE = 8             # 单字放大倍数

d = open(ROM, 'rb').read()
os.makedirs(OUT, exist_ok=True)

def glyph_img(i):
    im = Image.new('1', (16, 12), 1)      # 1 = 白
    px = im.load()
    a = BASE + i * PITCH
    for r in range(12):
        v = (d[a + r * 2] << 8) | d[a + r * 2 + 1]
        for c in range(16):
            if (v >> (15 - c)) & 1:
                px[c, r] = 0
    return im

# ---- 1) 单字 PNG ----
for i in range(LAST + 1):
    im = glyph_img(i).resize((16 * SCALE, 12 * SCALE), Image.NEAREST)
    im.save(os.path.join(OUT, '%04d.png' % i))

# ---- 2) 索引表 ----
with open(os.path.join(OUT, 'index.csv'), 'w', newline='', encoding='utf-8-sig') as fp:
    w = csv.writer(fp)
    w.writerow(['glyph_index', 'rom_offset_hex', 'png'])
    for i in range(LAST + 1):
        w.writerow([i, '0x%06X' % (BASE + i * PITCH), '%04d.png' % i])

# ---- 3) 拼版图（每张 300 字，带索引）----
COLS, ROWS = 12, 25
CW, CH = 16 * 4 + 14, 12 * 4 + 18
DIG = {'0': ("111", "101", "101", "101", "111"), '1': ("010", "110", "010", "010", "111"),
       '2': ("111", "001", "111", "100", "111"), '3': ("111", "001", "111", "001", "111"),
       '4': ("101", "101", "111", "001", "001"), '5': ("111", "100", "111", "001", "111"),
       '6': ("111", "100", "111", "101", "111"), '7': ("111", "001", "001", "001", "001"),
       '8': ("111", "101", "111", "101", "111"), '9': ("111", "101", "111", "001", "111")}

def draw_num(dr, x, y, s):
    for ci, ch in enumerate(str(s)):
        pat = DIG[ch]
        for r in range(5):
            for c in range(3):
                if pat[r][c] == '1':
                    dr.point((x + ci * 4 + c, y + r), fill=0)

page = 0
for start in range(0, LAST + 1, COLS * ROWS):
    img = Image.new('RGB', (COLS * CW + 6, ROWS * CH + 6), (255, 255, 255))
    dr = ImageDraw.Draw(img)
    for k in range(COLS * ROWS):
        i = start + k
        if i > LAST:
            break
        gx, gy = k % COLS, k // COLS
        x0, y0 = 6 + gx * CW, 6 + gy * CH
        draw_num(dr, x0, y0, i)
        g = glyph_img(i).resize((16 * 4, 12 * 4), Image.NEAREST).convert('RGB')
        img.paste(g, (x0, y0 + 9))
    img.save(os.path.join(OUT, 'sheet_%02d_%04d.png' % (page, start)))
    page += 1

print('single glyphs:', LAST + 1)
print('sheets       :', page)
print('folder       :', OUT)
