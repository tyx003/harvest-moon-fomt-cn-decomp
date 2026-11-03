import os, collections
OUT='D:/Gba/analysis/codemap'
rom=open('D:/Gba/HMCN.gba','rb').read()
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append(dict(addr=int(p[0],16),name=p[1],size=int(p[2]),callers=int(p[3])))
def real(n): return not n.startswith(('sub_','func_','get_','wrap_','thunk_'))
print('总计 %d' % len(rows))
print('  真实语义名 %d (%.0f%%)' % (sum(1 for r in rows if real(r['name'])), 100.0*sum(1 for r in rows if real(r['name']))/len(rows)))
print('  func_ 占位 %d' % sum(1 for r in rows if r['name'].startswith('func_')))
print('  其它自动 %d' % sum(1 for r in rows if r['name'].startswith(('get_','wrap_','thunk_'))))
print('  完全未命名 %d' % sum(1 for r in rows if r['name'].startswith('sub_')))
print()
print('=== layer2: 最大的 12 个（检查跳表合并）===')
for r in sorted(rows,key=lambda x:-x['size'])[:12]:
    a=r['addr']; n=r['size']
    o=a-0x08000000
    sw=0
    for i in range(o, min(o+n, len(rom)-4), 2):
        h=rom[i]|(rom[i+1]<<8)
        if h==0x4687: sw+=1   # mov pc, r0
        elif (h&0xFF87)==0x4687: sw+=1
    print('  0x%08X %6dB %-38s callers=%-3d switch(mov pc)=%d' % (a,n,r['name'],r['callers'],sw))