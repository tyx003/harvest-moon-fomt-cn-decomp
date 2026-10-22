import csv, json
from collections import Counter, defaultdict

us = open(r'D:\Gba\ref\fomt\baserom.gba', 'rb').read()
cn = open(r'D:\Gba\HMCN.gba', 'rb').read()
BASE = 0x08000000

def is_ptr(v):
    return (0x08000000 <= v < 0x09000000) or (0x02000000 <= v < 0x04000000) or (0x03000000 <= v < 0x04000000)

def classify(a, b):
    if len(a) != len(b) or len(a) < 2:
        return 'size', 0
    if a == b:
        return 'identical', 0
    diff = [i for i in range(len(a)) if a[i] != b[i]]
    # try both 4-byte phases
    for phase in (0, 2):
        ok = True
        for i in diff:
            w = ((i - phase) // 4) * 4 + phase
            if w < 0 or w + 4 > len(a):
                ok = False; break
            u = int.from_bytes(a[w:w + 4], 'little')
            c = int.from_bytes(b[w:w + 4], 'little')
            if not (is_ptr(u) and is_ptr(c)):
                ok = False; break
        if ok:
            return 'addr-literal', len(diff)
    return 'code', len(diff)

rows = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8')))
res = []
for r in rows:
    if not r['cn_addr'] or not r['size_us'] or not r['size_cn']:
        continue
    usz, csz = int(r['size_us']), int(r['size_cn'])
    ua = int(r['us_addr'], 16) - BASE
    ca = int(r['cn_addr'], 16) - BASE
    # compare the common prefix length, ignoring size mismatch here
    n = min(usz, csz)
    tag, ndiff = classify(us[ua:ua + n], cn[ca:ca + n])
    if usz != csz:
        tag2 = 'size+' + tag
    else:
        tag2 = tag
    res.append({'us_addr': r['us_addr'], 'cn_addr': r['cn_addr'], 'name': r['name'],
                'file': r['file'], 'size_us': usz, 'size_cn': csz,
                'how': r['how'], 'verdict': tag2, 'diff_bytes': ndiff})

with open(r'D:\Gba\analysis\func_byte_compare.csv', 'w', newline='', encoding='utf-8') as fp:
    w = csv.DictWriter(fp, fieldnames=list(res[0].keys())); w.writeheader(); w.writerows(res)

print('compared:', len(res))
print(Counter(r['verdict'] for r in res).most_common())
print()
for hv in ('match', 'aligned'):
    sub = [r for r in res if r['how'] == hv]
    print(hv, len(sub), Counter(r['verdict'] for r in sub).most_common(6))
