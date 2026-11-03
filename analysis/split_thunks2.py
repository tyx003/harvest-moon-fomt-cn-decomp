import re, os
BASE='D:/Gba/recon/fomt_cn/assets'
pat=re.compile(r'incbin "HMCN.gba", (0x[0-9A-Fa-f]+), (0x[0-9A-Fa-f]+)')
def blocks_of(fn):
    lines=open(fn,encoding='utf-8',errors='replace').read().splitlines(True)
    out=[]
    i=0
    while i<len(lines):
        m=pat.search(lines[i])
        if not m: i+=1; continue
        j=i
        while j>=0 and not lines[j].strip().startswith('.global '): j-=1
        out.append((int(m.group(1),16), int(m.group(2),16), lines[j:i+1]))
        i+=1
    return out
B=blocks_of(os.path.join(BASE,'cn_fill_043a.s'))+blocks_of(os.path.join(BASE,'cn_fill_043b.s'))
B.sort(key=lambda x:x[0])
print('总块 %d' % len(B))
REGIONS=[(0x3F550,0x50AE8,'.cn_fill_043a1'),(0x50B18,0x50BDC,'.cn_fill_043a2'),(0x50C24,0x9AB3C,'.cn_fill_043b')]
for lo,hi,sec in REGIONS:
    body=[]; tot=0
    for a,s,lns in B:
        if a>=lo and a+s<=hi:
            body.extend(lns); tot+=s
    hdr=['@ ==================================================================\n',
         '@ %s  0x%06X-0x%06X (0x%X bytes)\n' % (sec,lo,hi,hi-lo),
         '@ ==================================================================\n','\n',
         '\t.section %s,"a",%%progbits\n' % sec,'\n']
    fn=os.path.join(BASE,sec.strip('.')+'.s')
    open(fn,'w',encoding='utf-8').writelines(hdr+body)
    print('  %s: %d 字节 (期望 %d) %s' % (os.path.basename(fn),tot,hi-lo,'OK' if tot==hi-lo else '*** 不符 ***'))