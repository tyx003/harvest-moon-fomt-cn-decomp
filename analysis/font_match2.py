"""逐字匹配（HZK12 + mplus），并用用户给的 mapping 当候选，三方取最优。"""
import numpy as np, csv, os
from PIL import Image, ImageDraw, ImageFont

ROM  = r'D:\Gba\HMCN.gba'
BASE = 0x752E7C
NG   = 6923
OUT  = r'D:\Gba\analysis\font_final.csv'

d = open(ROM, 'rb').read()
A = np.zeros((NG, 12, 16), bool)
for i in range(NG):
    a = BASE + i * 24
    for r in range(12):
        v = (d[a + r*2] << 8) | d[a + r*2 + 1]
        for c in range(16):
            A[i, r, c] = (v >> (15 - c)) & 1

def canon(b, S=20):
    ys, xs = np.nonzero(b)
    if len(ys) == 0:
        return None
    r = b[ys.min():ys.max()+1, xs.min():xs.max()+1]
    out = np.zeros((S, S), bool)
    h, w = min(S, r.shape[0]), min(S, r.shape[1])
    out[:h, :w] = r[:h, :w]
    return out

X = np.zeros((NG, 400), np.float32)
for i in range(NG):
    c = canon(A[i])
    if c is not None:
        X[i] = c.reshape(-1)
nx = X.sum(1)

# --- 用户 mapping ---
user = {}
mp = r'D:\Gba\analysis\font_glyphs\output\mapping.csv'
for r in csv.DictReader(open(mp, encoding='utf-8-sig')):
    user[int(r['index'])] = r['char']

# --- HZK12 ---
hzk = open(r'D:\Gba\analysis\font_glyphs\data\HZK12.bin', 'rb').read()
hk_ch, hk_g = [], []
for hi in range(0xB0, 0xF8):
    for lo in range(0xA1, 0xFF):
        try:
            ch = bytes([hi, lo]).decode('gb2312')
        except Exception:
            continue
        off = ((hi - 0xA1) * 94 + (lo - 0xA1)) * 24
        if off + 24 > len(hzk):
            continue
        g = np.zeros((12, 16), bool)
        for r in range(12):
            v = (hzk[off + r*2] << 8) | hzk[off + r*2 + 1]
            for c in range(16):
                g[r, c] = (v >> (15 - c)) & 1
        if g.sum():
            hk_ch.append(ch); hk_g.append(g)

def mat(gl):
    out = np.zeros((len(gl), 400), np.float32)
    for i, g in enumerate(gl):
        c = canon(g)
        if c is not None:
            out[i] = c.reshape(-1)
    return out

Y = mat(hk_g); ny = Y.sum(1)
S = X @ Y.T
bestH = S.argmax(1); vH = S[np.arange(NG), bestH]
iouH = vH / np.maximum(nx + ny[bestH] - vH, 1)

# --- mplus (只对有用户 mapping 的字做候选) ---
try:
    font = ImageFont.truetype(r'D:\Gba\analysis\font_glyphs\data\mplus_hzk_12.ttf', 12)
except Exception:
    font = None

def mplus_glyph(ch):
    im = Image.new('L', (16, 16), 0)
    ImageDraw.Draw(im).text((0, 0), ch, fill=255, font=font)
    a = np.array(im) > 96
    g = np.zeros((12, 16), bool)
    h = min(12, a.shape[0]); w = min(16, a.shape[1])
    g[:h, :w] = a[:h, :w]
    return g

rows = []
for i in range(NG):
    cands = []
    ch_u = user.get(i, '')
    if ch_u and ch_u not in ('?', 'EMPTY', ''):
        c = canon(mplus_glyph(ch_u)) if font else None
        sc = 0.0
        if c is not None:
            u = c.reshape(-1); inter = (X[i] * u).sum()
            sc = inter / max(nx[i] + u.sum() - inter, 1)
        cands.append((sc + 0.05, ch_u, 'user'))     # 轻微加权
    cands.append((float(iouH[i]), hk_ch[bestH[i]], 'hzk'))
    cands.sort(reverse=True)
    sc, ch, src = cands[0]
    rows.append((i, ch, round(float(iouH[i]), 3), round(sc, 3), src))

with open(OUT, 'w', newline='', encoding='utf-8-sig') as fp:
    w = csv.writer(fp); w.writerow(['index', 'char', 'iou_hzk', 'score', 'src'])
    for r in rows: w.writerow(r)

src = {}
for r in rows: src[r[4]] = src.get(r[4], 0) + 1
print('sources:', src)
for i in (578, 629, 709, 1625, 2363, 1253, 1093):
    print(i, rows[i])
