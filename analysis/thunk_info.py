import re, os, struct
BASE='D:/Gba/recon/fomt_cn'
rom=open('D:/Gba/HMCN.gba','rb').read()
# 建立 地址 -> 填充符号名
m={}
for fn in ('assets/cn_fill_043a.s','assets/cn_fill_043b.s'):
    cur=None
    for l in open(os.path.join(BASE,fn),encoding='utf-8',errors='replace'):
        s=l.strip()
        if s.startswith('.global '): cur=s.split()[1]
        mm=re.search(r'incbin "HMCN.gba", (0x[0-9A-Fa-f]+), (0x[0-9A-Fa-f]+)', l)
        if mm: m[int(mm.group(1),16)]=cur
targets=[(0x50AE8,0x50128),(0x50AF4,0x50170),(0x50B00,0x50188),(0x50B0C,0x5019C),
         (0x50BE8,0x508C8),(0x50BF4,0x508DC),(0x50C00,0x509A4),(0x50C0C,0x509B8),(0x50C18,0x509F0)]
for a,t in targets:
    o=a; b=rom[o:o+12]
    print('0x%08X -> bl 0x%08X   sym=%s' % (0x08000000+a, 0x08000000+t, m.get(t,'?未找到?')))
    print('     bytes:', ' '.join('%02X'%x for x in b))