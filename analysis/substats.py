import os, collections
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append(dict(addr=int(p[0],16),name=p[1],size=int(p[2]),callers=int(p[3])))
un=[r for r in rows if r['name'].startswith('sub_')]
print('sub_ 总数: %d' % len(un))
print()
print('按大小分布:')
buckets=[(0,8,'<=8B'),(9,16,'9-16B'),(17,32,'17-32B'),(33,64,'33-64B'),(65,128,'65-128B'),(129,256,'129-256B'),(257,1024,'257-1K'),(1025,10**9,'>1K')]
for lo,hi,lab in buckets:
    n=sum(1 for r in un if lo<=r['size']<=hi)
    print('  %-10s %4d' % (lab,n))
print()
print('按调用者:')
print('  callers=0   %4d  (只通过函数指针可达，或误判)' % sum(1 for r in un if r['callers']==0))
print('  callers=1   %4d' % sum(1 for r in un if r['callers']==1))
print('  callers>=2  %4d' % sum(1 for r in un if r['callers']>=2))
print()
print('可能的碎片（<=16B 且 callers<=1）: %d' % sum(1 for r in un if r['size']<=16 and r['callers']<=1))
print('可能的跳表 case（<=64B 且 callers=0）: %d' % sum(1 for r in un if r['size']<=64 and r['callers']==0))