import re, os
BASE='D:/Gba/recon/fomt_cn'
pat=re.compile(r'incbin "HMCN.gba", (0x[0-9A-Fa-f]+), (0x[0-9A-Fa-f]+)')
def load(fn):
    lines=open(fn,encoding='utf-8',errors='replace').read().splitlines(True)
    blocks=[]  # (start_line, end_line, off, size, sym)
    cur=None; i=0
    while i < len(lines):
        l=lines[i]
        s=l.strip()
        if s.startswith('.global '): cur=s.split()[1]
        m=pat.search(l)
        if m:
            # 回溯找块起点（.global 行）
            j=i
            while j>=0 and not lines[j].strip().startswith('.global '): j-=1
            blocks.append([j, i, int(m.group(1),16), int(m.group(2),16), cur])
        i+=1
    return lines, blocks
la,ba=load(os.path.join(BASE,'assets/cn_fill_043a.s'))
lb,bb=load(os.path.join(BASE,'assets/cn_fill_043b.s'))
print('043a 块数 %d, 043b 块数 %d' % (len(ba),len(bb)))
allb=[(b[2],b[3],'a',b[0],b[1]) for b in ba]+[(b[2],b[3],'b',b[0],b[1]) for b in bb]
allb.sort()
def emit(regions):
    'regions: list of (start_addr, section_name)'
    outs={}
    for st,sec in regions: outs[st]=[]
    cur=regions[0][0]
    for off,size,src,s,e in allb:
        a=off;
        # 属于哪个区域
        owner=None
        for st,sec in regions:
            if a>=st: owner=(st,sec)
        if owner is None: continue
        st,sec=owner
        if a+size> (regions[regions.index((st,sec))+1][0] if regions.index((st,sec))+1<len(regions) else 10**9):
            continue  # 跳过被挖掉的区域
        lines = la if src=='a' else lb
        outs[st].extend(lines[s:e+1])
    for st,sec in regions:
        fn=os.path.join(BASE,'assets',sec.strip('.')+'.s')
        hdr=['@ ==================================================================\n',
             '@ %s  0x%06X-\n' % (sec,st),
             '@ ==================================================================\n','\n',
             '\t.section %s,"a",%%progbits\n' % sec,'\n']
        # 去掉原文件里残留的 .section 行
        body=[l for l in outs[st] if not l.strip().startswith('.section')]
        open(fn,'w',encoding='utf-8').writelines(hdr+body)
        print('  写出 %s  块数 %d' % (os.path.basename(fn), len(body)//5))
emit([(0x3F550,'.cn_fill_043a1'),(0x50B18,'.cn_fill_043a2'),(0x50C24,'.cn_fill_043b')])