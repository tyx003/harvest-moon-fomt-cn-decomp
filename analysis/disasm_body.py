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

TERM = re.compile(r'^(bx\s|pop\s*\{[^}]*pc|mov\s+pc,|ldr\s+pc,)')
def body_end(a):
    """index of last return-ish instruction in the US instruction list"""
    last = -1
    for i, ins in enumerate(a):
        if TERM.match(ins):
            last = i
    return last

rows=[r for r in csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv',encoding='utf-8'))
      if r['cn_addr'] and r['size_us'] and int(r['size_us'])>=2]
out=[]
for r in rows:
    ua=int(r['us_addr'],16); ca=int(r['cn_addr'],16); sz=int(r['size_us'])
    a=dis(US,ua,sz); b=dis(CN,ca,sz)
    k=body_end(a)
    if k < 0:
        v='no-term'
    elif len(b) <= k:
        v='cn-short'
    elif a[:k+1] == b[:k+1]:
        v='same-body'
    else:
        # how far does it match?
        m=0
        for x,y in zip(a[:k+1],b[:k+1]):
            if x!=y: break
            m+=1
        v='diff-start' if m==0 else ('diff-early' if m<k*0.5 else 'diff-late')
    out.append({'us_addr':r['us_addr'],'cn_addr':r['cn_addr'],'name':r['name'],'file':r['file'],
                'size_us':r['size_us'],'how':r['how'],'verdict':v})
with open(r'D:\Gba\analysis\disasm_body.csv','w',newline='',encoding='utf-8') as fp:
    w=csv.DictWriter(fp,fieldnames=list(out[0].keys())); w.writeheader(); w.writerows(out)
c=Counter(o['verdict'] for o in out)
print('total',len(out))
for k,v in c.most_common(): print(f'  {k:12s} {v:5d}  {v/len(out):.1%}')
