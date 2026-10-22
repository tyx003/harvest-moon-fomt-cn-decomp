"""给没有 CN 地址的 USA 函数做内容搜索补齐。

策略：取 USA 函数前 16 字节，在 CN 代码区 ±0x1000 内找所有出现位置，
用更长前缀打分（允许地址/字面量差异），取最高分且唯一的候选。
"""
import csv, bisect
BASE = 0x08000000
us = open(r'D:\Gba\ref\fomt\baserom.gba', 'rb').read()
cn = open(r'D:\Gba\HMCN.gba', 'rb').read()
LO, HI = 0xC0, 0xE7A40

rows2 = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8')))
rows1 = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions.csv', encoding='utf-8')))
by_name_1 = {r['name']: r for r in rows1}

# 锚点 delta
anch = []
for r in rows1:
    if r['cn_addr'] and r['match'] in ('match', 'interp-exact'):
        anch.append((int(r['us_addr'], 16), int(r['cn_addr'], 16)))
anch.sort()
au = [a for a, _ in anch]
def delta(a):
    if not anch: return 0
    k = bisect.bisect_left(au, a)
    if k <= 0: return anch[0][1] - anch[0][0]
    if k >= len(anch): return anch[-1][1] - anch[-1][0]
    lo, hi = anch[k-1], anch[k]
    return (lo[1]-lo[0]) if (a-lo[0] <= hi[0]-a) else (hi[1]-hi[0])

def score(uoff, coff, n):
    a = us[uoff:uoff+n]; b = cn[coff:coff+n]
    return sum(1 for x, y in zip(a, b) if x == y)

out = []
filled = 0
for r in rows2:
    if r['cn_addr']:
        out.append(r); continue
    ua = int(r['us_addr'], 16)
    uoff = ua - BASE
    sz = int(r['size_us'] or 0)
    if sz < 8:
        # 极短函数：用完整字节在估计地址附近找，取最近的一个
        est0 = (ua + delta(ua)) - BASE
        key0 = us[uoff:uoff+sz]
        best0 = None
        for dd in range(-0x40, 0x42, 2):
            p0 = est0 + dd
            if LO <= p0 and p0 + sz <= HI and cn[p0:p0+sz] == key0:
                if best0 is None or abs(dd) < abs(best0[1]):
                    best0 = (p0, dd)
        if best0:
            r = dict(r); r['cn_addr'] = '%08X' % (best0[0] + BASE)
            r['how'] = 'short-proximity'; filled += 1
        out.append(r); continue
    est = (ua + delta(ua)) - BASE
    key = us[uoff:uoff+16]
    if len(key) < 16:
        out.append(r); continue
    cands = []
    p = cn.find(key, max(LO, est-0x1000), min(HI, est+0x1000+16))
    while p >= 0:
        cands.append(p)
        p = cn.find(key, p+1, min(HI, est+0x1000+16))
    best = None
    for c in cands:
        s = score(uoff, c, min(sz, 64))
        if best is None or s > best[1]:
            best = (c, s)
    if best and best[1] >= 0.85 * min(sz, 64):
        r = dict(r)
        r['cn_addr'] = '%08X' % (best[0] + BASE)
        r['how'] = 'content-search'
        filled += 1
    out.append(r)

with open(r'D:\Gba\analysis\cn_us_functions3.csv', 'w', newline='', encoding='utf-8') as fp:
    w = csv.DictWriter(fp, fieldnames=list(rows2[0].keys())); w.writeheader(); w.writerows(out)

total = len(out)
mapped = sum(1 for r in out if r['cn_addr'])
print('functions', total, 'mapped now', mapped, 'newly filled', filled)
