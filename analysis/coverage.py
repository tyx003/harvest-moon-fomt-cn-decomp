import re, collections, os
MAP='D:/Gba/recon/fomt_cn/hmcn.map'
lines=open(MAP, errors='ignore').read().splitlines()
# 找到 memory map 起点
i0=next(i for i,l in enumerate(lines) if 'Linker script and memory map' in l)
pat=re.compile(r'^\s+\.(\S+)\s+0x([0-9a-fA-F]+)\s+0x([0-9a-fA-F]+)\s+(\S+)$')
byobj=collections.defaultdict(int)
ranges=[]
for l in lines[i0:]:
    m=pat.match(l)
    if not m: continue
    sec,addr,size,obj=m.group(1),int(m.group(2),16),int(m.group(3),16),m.group(4)
    if addr < 0x08000000 or addr > 0x08800000: continue
    if '//' in obj or obj.startswith('*'): continue
    byobj[obj]+=size
    ranges.append((addr,size,obj))
print('目标文件数: %d, 片段: %d' % (len(byobj), len(ranges)))
src=sum(v for k,v in byobj.items() if '/src/' in k)
asmf=sum(v for k,v in byobj.items() if '/asm/' in k)
print('src/*.o  总字节: %d' % src)
print('asm/*.o  总字节: %d' % asmf)
print('代码区总大小: 948800')
print()
print('=== 按目标文件排序（前 25）===')
for k,v in sorted(byobj.items(), key=lambda kv:-kv[1])[:25]:
    print('  %-42s %7d' % (k, v))
print()
# 地址覆盖：src 覆盖的区间
sr=[r for r in ranges if '/src/' in r[2]]
sr.sort()
merged=[]
for a,s,o in sr:
    if merged and a<=merged[-1][1]: merged[-1][1]=max(merged[-1][1],a+s)
    else: merged.append([a,a+s])
cov=sum(b-a for a,b in merged)
print('src 覆盖的地址区间数: %d, 总覆盖 %d 字节 (%.1f%%)' % (len(merged), cov, 100.0*cov/948800))
print('前 10 个区间:')
for a,b in merged[:10]: print('   0x%08X - 0x%08X  (%d B)' % (a,b,b-a))