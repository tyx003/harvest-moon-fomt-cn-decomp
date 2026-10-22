import csv, random
us = open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
cn = open(r'D:\Gba\HMCN.gba','rb').read()
rows = [r for r in csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv', encoding='utf-8')) if r['cn_addr']]
random.seed(1)
samp = random.sample(rows, min(300, len(rows)))
stats = []
for r in samp:
    ua = int(r['us_addr'],16)-0x08000000; ca = int(r['cn_addr'],16)-0x08000000
    sz = min(int(r['size_us']), 64)
    a = us[ua:ua+sz]; b = cn[ca:ca+sz]
    if not a: continue
    same = sum(1 for x,y in zip(a,b) if x==y)
    stats.append(same/len(a))
stats.sort()
import statistics
print('n=',len(stats),'median byte-match=%.3f'%statistics.median(stats))
print('>=90%%: %d, 50-90%%: %d, <50%%: %d' % (sum(1 for s in stats if s>=0.9), sum(1 for s in stats if 0.5<=s<0.9), sum(1 for s in stats if s<0.5)))
