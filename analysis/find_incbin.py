import re
P='D:/Gba/recon/fomt_cn/assets/cn_fill_043.s'
lines=open(P,encoding='utf-8',errors='replace').read().splitlines()
pat=re.compile(r'incbin "HMCN.gba", (0x[0-9A-Fa-f]+), (0x[0-9A-Fa-f]+)')
blocks=[]
for i,l in enumerate(lines):
    m=pat.search(l)
    if not m: continue
    blocks.append([i,int(m.group(1),16),int(m.group(2),16)])
print('incbin 块: %d' % len(blocks))
T=0x50BDC
for i,a,n in blocks:
    if a<=T<a+n:
        print('命中 行%d: off=0x%X size=0x%X end=0x%X' % (i+1,a,n,a+n))
        print('  切点 A=0x%X (相对 0x%X), B=0x%X' % (T, T-a, T+12))
        break
else:
    print('未命中，列出邻近块:')
    for i,a,n in blocks:
        if 0x4F000<=a<=0x52000: print('   行%d off=0x%X size=0x%X end=0x%X' % (i+1,a,n,a+n))