import csv, re, subprocess
from collections import Counter
OBJDUMP = r'C:\ARMGNU\bin\arm-none-eabi-objdump.exe'
US = r'D:\Gba\ref\fomt\baserom.gba'; CN = r'D:\Gba\HMCN.gba'
ADDR = re.compile(r'0x[0-9a-f]{6,8}')
def dis(path, start, n):
    out = subprocess.run([OBJDUMP,'-D','-b','binary','-m','armv4t','-M','force-thumb',
        '--adjust-vma=0x08000000',f'--start-address=0x{start:08x}',f'--stop-address=0x{start+n:08x}',path],
        capture_output=True,text=True).stdout
    r=[]
    for line in out.splitlines():
        m=re.match(r'^\s*[0-9a-f]+:\s+[0-9a-f ]+\s+(\S+.*)$',line)
        if m: r.append(ADDR.sub('ADDR',m.group(1).strip()))
    return r
rows=[r for r in csv.DictReader(open(r'D:\Gba\analysis\disasm_all.csv',encoding='utf-8')) if r['verdict']!='identical']
print('non-identical', len(rows))
lead=Counter(); ex=[]
for r in rows:
    ua=int(r['us_addr'],16); ca=int(r['cn_addr'],16); sz=int(r['size_us'])
    a=dis(US,ua,sz); b=dis(CN,ca,sz)
    k=0
    for x,y in zip(a,b):
        if x!=y: break
        k+=1
    frac = k/max(1,min(len(a),len(b)))
    if k==0: lead['0 (start differs)']+=1
    elif frac<0.5: lead['<50%']+=1
    elif frac<0.9: lead['50-90%']+=1
    elif frac<1.0: lead['90-100%']+=1
    else: lead['all']+=1
    if k==0 and len(ex)<5: ex.append((r['name'],r['file'],a[:2],b[:2]))
print(lead.most_common())
for e in ex: print(' start-diff:',e[0],e[1],e[2],'|',e[3])
