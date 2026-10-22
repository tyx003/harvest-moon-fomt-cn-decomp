"""独立逐字匹配：CN 字模 vs HZK12（GB2312），不做单调对齐，避免漂移。"""
import numpy as np, os, csv

ROM   = r'D:\Gba\HMCN.gba'
BASE  = 0x752E7C
PITCH = 24
NG    = 6923
HZK   = r'D:\Gba\analysis\font_glyphs\data\HZK12.bin'
OUT   = r'D:\Gba\analysis\hzk_match.csv'

d = open(ROM, 'rb').read()

# ---- CN 字模 ----
A = np.zeros((NG, 12, 16), bool)
for i in range(NG):
    a = BASE + i * PITCH
    for r in range(12):
        v = (d[a + r * 2] << 8) | d[a + r * 2 + 1]
        for c in range(16):
            A[i, r, c] = (v >> (15 - c)) & 1

# ---- HZK12 参考 ----
hzk = open(HZK, 'rb').read()
chars, refs = [], []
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
            v = (hzk[off + r * 2] << 8) | hzk[off + r * 2 + 1]
            for c in range(16):
                g[r, c] = (v >> (15 - c)) & 1
        if g.sum() == 0:
            continue
        chars.append(ch); refs.append(g)

def canon(bits, S=20):
    ys, xs = np.nonzero(bits)
    if len(ys) == 0:
        return None
    r = bits[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    out = np.zeros((S, S), bool)
    h, w = min(S, r.shape[0]), min(S, r.shape[1])
    out[:h, :w] = r[:h, :w]
    return out

def canon_all(arr):
    out = np.zeros((len(arr), 400), np.float32)
    for i in range(len(arr)):
        c = canon(arr[i])
        if c is not None:
            out[i] = c.reshape(-1)
    return out

X = canon_all(A)          # (NG, 400)
Y = canon_all(np.array(refs))   # (NR, 400)
nx = X.sum(1); ny = Y.sum(1)

S = X @ Y.T                       # (NG, NR) 交集
best = S.argmax(1)
bestv = S[np.arange(NG), best]
iou = bestv / np.maximum(nx + ny[best] - bestv, 1)

with open(OUT, 'w', newline='', encoding='utf-8-sig') as fp:
    w = csv.writer(fp)
    w.writerow(['index', 'hzk_char', 'iou', 'ink'])
    for i in range(NG):
        w.writerow([i, chars[best[i]], round(float(iou[i]), 3), int(nx[i])])

good = (iou >= 0.6).sum()
print('refs:', len(chars), 'glyphs:', NG)
print('IoU>=0.6:', good, '  >=0.8:', int((iou >= 0.8).sum()))
