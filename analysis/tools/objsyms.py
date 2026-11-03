import re,sys,subprocess
MAP=r'D:\Gba\ref\fomt\fomt.map'
b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
obj=sys.argv[1]
lines=open(MAP,encoding='utf-8',errors='replace').read().splitlines()
start=None;end=None
for i,l in enumerate(lines):
    if re.match(r'\s'+re.escape(obj)+r'\(\.\w+\)',l): start=i
    elif start is not None and re.match(r'\s\S+\.o\(\.\w+\)',l): end=i; break
sec=None
syms=[]
for l in lines[start:end]:
    m=re.match(r'\s+0x([0-9a-f]{8})\s+(\S+)$',l)
    if m: syms.append((int(m.group(1),16),m.group(2)))
syms.sort()
for k,(a,name) in enumerate(syms):
    nxt = syms[k+1][0] if k+1<len(syms) else None
    off=a-0x08000000
    key=b[off:off+24]
    p=r.find(key, max(0,off-0x300), off+0x300)
    retail = p if p>=0 else None
    sz = (nxt-a) if nxt else None
    print(f"{name:40s} build=0x{off:06X} size={'-' if sz is None else hex(sz)} retail={'-' if retail is None else hex(retail)} shift={'-' if retail is None or retail<0 else retail-off}")
