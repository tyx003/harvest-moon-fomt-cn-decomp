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
rows=[r for r in csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv',encoding='utf-8'))
      if r['cn_addr'] and r['size_us'] and int(r['size_us'])>=2]
out=[]
for r in rows:
    ua=int(r['us_addr'],16); ca=int(r['cn_addr'],16); sz=int(r['size_us'])
    a=dis(US,ua,sz); b=dis(CN,ca,sz)
    if a==b: v='identical'
    elif len(a)!=len(b): v='shape'
    else: v='code'
    out.append({**r,'verdict':v})
with open(r'D:\Gba\analysis\disasm_all.csv','w',newline='',encoding='utf-8') as fp:
    w=csv.DictWriter(fp,fieldnames=[k for k in out[0] if k in ('us_addr','cn_addr','name','file','size_us','how','verdict')])
    w.writeheader(); w.writerows([{k:o[k] for k in w.fieldnames} for o in out])
c=Counter(o['verdict'] for o in out)
print('total',len(out),c.most_common())
print('identical ratio: %.1f%%'%(100*c['identical']/len(out)))
