import csv, re, subprocess, sys
OBJDUMP = r'C:\ARMGNU\bin\arm-none-eabi-objdump.exe'
US = r'D:\Gba\ref\fomt\baserom.gba'; CN = r'D:\Gba\HMCN.gba'
ADDR = re.compile(r'0x[0-9a-f]{6,8}')
def dis(path, start, n):
    out = subprocess.run([OBJDUMP,'-D','-b','binary','-m','armv4t','-M','force-thumb',
        '--adjust-vma=0x08000000',f'--start-address=0x{start:08x}',f'--stop-address=0x{start+n:08x}',path],
        capture_output=True,text=True).stdout
    res=[]
    for line in out.splitlines():
        m=re.match(r'^\s*([0-9a-f]+):\s+([0-9a-f ]+)\s+(\S+.*)$',line)
        if m: res.append((m.group(1),m.group(3).strip()))
    return res
rows=list(csv.DictReader(open(r'D:\Gba\analysis\cn_us_functions2.csv',encoding='utf-8')))
want=sys.argv[1]
n=int(sys.argv[2]) if len(sys.argv)>2 else 6
shown=0
for r in rows:
    if r['file']!=want or not r['cn_addr'] or not r['size_us']: continue
    ua=int(r['us_addr'],16); ca=int(r['cn_addr'],16); sz=int(r['size_us'])
    a=dis(US,ua,sz); b=dis(CN,ca,sz)
    na=[ADDR.sub('ADDR',x[1]) for x in a]; nb=[ADDR.sub('ADDR',x[1]) for x in b]
    if na==nb: continue
    shown+=1
    if shown>n: break
    print(f"=== {r['name']} us={r['us_addr']} cn={r['cn_addr']} size={sz}")
    cnt=0
    for i,(x,y) in enumerate(zip(na,nb)):
        if x!=y:
            print(f"   [{i}] US: {x}")
            print(f"       CN: {y}")
            cnt+=1
            if cnt>=6: break
