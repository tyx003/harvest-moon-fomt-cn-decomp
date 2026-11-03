import re, os
BASE='D:/Gba/recon/fomt_cn/assets'
pat=re.compile(r'incbin "HMCN.gba", (0x[0-9A-Fa-f]+), (0x[0-9A-Fa-f]+)')
for fn in ('cn_fill_043a1.s','cn_fill_043a2.s','cn_fill_043b.s'):
    p=os.path.join(BASE,fn)
    tot=0; first=None; last=None; n=0; syms=[]
    for l in open(p,encoding='utf-8',errors='replace'):
        m=pat.search(l)
        if not m: continue
        a=int(m.group(1),16); s=int(m.group(2),16)
        if first is None: first=a
        last=a+s; tot+=s; n+=1
    print('%s: %d 块, 0x%X-0x%X, 共 0x%X 字节' % (fn,n,first,last,tot))