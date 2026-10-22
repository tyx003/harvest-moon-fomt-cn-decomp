import csv, re, subprocess, sys
OBJDUMP = r'C:\ARMGNU\bin\arm-none-eabi-objdump.exe'
US = r'D:\Gba\ref\fomt\baserom.gba'; CN = r'D:\Gba\HMCN.gba'
ADDR = re.compile(r'0x[0-9a-f]{6,8}')
def dis(path, start, n):
    out = subprocess.run([OBJDUMP,'-D','-b','binary','-m','armv4t','-M','force-thumb',
        '--adjust-vma=0x08000000',f'--start-address=0x{start:08x}',f'--stop-address=0x{start+n:08x}',path],
        capture_output=True,text=True).stdout
    r=[]
    for line in out.splitlines():
        m=re.match(r'^\s*([0-9a-f]+):\s+([0-9a-f ]+)\s+(\S+.*)$',line)
        if m: r.append((m.group(1),ADDR.sub('ADDR',m.group(3).strip())))
    return r
rows=[r for r in csv.DictReader(open(r'D:\Gba\analysis\disasm_all.csv',encoding='utf-8')) if r['verdict']!='identical']
sel=[r for r in rows if r['file'].startswith('src_') and r['size_us']]
# bucket by prefix match
res=[]
for r in sel:
    ua=int(r['us_addr'],16); ca=int(r['cn_addr'],16); sz=int(r['size_us'])
    a=dis(US,ua,sz); b=dis(CN,ca,sz)
    k=0
    for x,y in zip(a,b):
        if x[1]!=y[1]: break
        k+=1
    res.append((k/max(1,min(len(a),len(b))),k,len(a),r,a,b))
res.sort(key=lambda t: t[0], reverse=True)
for frac,k,n,r,a,b in res[:6]:
    print(f"=== {r['name']} ({r['file']}) us={r['us_addr']} cn={r['cn_addr']} size={r['size_us']} prefix={k}/{n}")
    for i in range(max(0,k-2), min(len(a),k+4)):
        ua = a[i] if i<len(a) else None; cb = b[i] if i<len(b) else None
        print(f"   [{i:3d}] US {ua}")
        print(f"         CN {cb}")
    print()
