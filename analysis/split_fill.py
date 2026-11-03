import re, os
BASE='D:/Gba/recon/fomt_cn'
P=os.path.join(BASE,'assets/cn_fill_043.s')
lines=open(P,encoding='utf-8',errors='replace').read().splitlines(True)
ig=next(i for i,l in enumerate(lines) if l.strip()=='.global func_08050E50')
ic=next(i for i,l in enumerate(lines) if 'incbin' in l and '0x50BDC' in l)
print('global 行:',ig+1,' incbin 行:',ic+1)
A=lines[:ig]
B=lines[ic+1:]
# A 的 section 改名
A=[l.replace('.cn_fill_043','.cn_fill_043a') if l.strip().startswith('.section') else l for l in A]
hdr=['@ ==================================================================\n','@ 01_code fill part A 0x03F550-0x050BDC\n','@ ==================================================================\n','\n']
open(os.path.join(BASE,'assets/cn_fill_043a.s'),'w',encoding='utf-8').writelines(hdr+A)
hdrb=['@ ==================================================================\n','@ 01_code fill part B 0x050BE8-0x09AB3C\n','@ ==================================================================\n','\n','\t.section .cn_fill_043b,"a",%progbits\n','\n']
# B 开头可能有空行，去掉
while B and B[0].strip()=='': B=B[1:]
open(os.path.join(BASE,'assets/cn_fill_043b.s'),'w',encoding='utf-8').writelines(hdrb+B)
os.remove(P)
print('A 行数:',len(hdr)+len(A),' B 行数:',len(hdrb)+len(B))
# 校验总字节
def total(fn):
    s=0
    for l in open(fn,encoding='utf-8',errors='replace'):
        m=re.search(r'incbin "HMCN.gba", (0x[0-9A-Fa-f]+), (0x[0-9A-Fa-f]+)', l)
        if m: s+=int(m.group(2),16)
    return s
ta=total(os.path.join(BASE,'assets/cn_fill_043a.s')); tb=total(os.path.join(BASE,'assets/cn_fill_043b.s'))
print('A 字节 0x%X, B 字节 0x%X, 合计 0x%X (应为 0x5B5EC-0xC=0x5B5E0)' % (ta,tb,ta+tb))