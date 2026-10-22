import csv
from collections import Counter
US = open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
import sys
CN = US if len(sys.argv)>1 else open(r'D:\Gba\HMCN.gba','rb').read()
BASE = 0x08000000
W = 24
CN_LO, CN_HI = 0xC0, 0xE7A40

# index every W-byte window of the CN code region
idx = {}
for i in range(CN_LO, CN_HI - W, 2):
    idx.setdefault(hash(CN[i:i+W]), []).append(i)

rows = list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8')))
rows = [r for r in rows if r['size_us'] and int(r['size_us']) >= W]
res = []
for r in rows:
    ua = int(r['us_addr'],16) - BASE
    sz = int(r['size_us'])
    buf = US[ua:ua+sz]
    if len(buf) < W: continue
    starts = list(range(0, len(buf)-W+1, 4))
    if not starts or starts[-1] != len(buf)-W: starts.append(len(buf)-W)
    hits = 0
    for o in starts:
        if hash(buf[o:o+W]) in idx:
            hits += 1
    res.append({'us_addr': r['us_addr'], 'name': r['name'], 'file': r['file'],
                'size_us': sz, 'windows': len(starts), 'found': hits,
                'frac': round(hits/len(starts), 3)})
with open(r'D:\Gba\analysis\verbatim.csv','w',newline='',encoding='utf-8') as fp:
    w=csv.DictWriter(fp,fieldnames=list(res[0].keys())); w.writeheader(); w.writerows(res)

tot=len(res)
full=sum(1 for r in res if r['frac']==1.0)
high=sum(1 for r in res if r['frac']>=0.9)
mid=sum(1 for r in res if 0.3<=r['frac']<0.9)
low=sum(1 for r in res if r['frac']<0.3)
print(f'functions: {tot}')
print(f'fully verbatim in CN: {full} ({full/tot:.1%})')
print(f'>=90% verbatim:       {high} ({high/tot:.1%})')
print(f'30-90%:               {mid} ({mid/tot:.1%})')
print(f'<30%:                 {low} ({low/tot:.1%})')
print()
from collections import Counter as C
print('by file (fully verbatim / total):')
agg=C()
for r in res: agg[r['file']]+=1
fullc=C(r['file'] for r in res if r['frac']==1.0)
for f,n in agg.most_common(15):
    print(f'   {f:28s} {fullc[f]:4d}/{n:4d}')
