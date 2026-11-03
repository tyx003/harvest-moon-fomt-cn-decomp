import re
b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
lines=open(r'D:\Gba\ref\fomt\fomt.map',encoding='utf-8',errors='replace').read().splitlines()
secs=[]
for l in lines:
    m=re.match(r'\s\.(\w+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$',l)
    if m:
        a=int(m.group(2),16)
        if 0x08000000<=a<0x08080000:
            secs.append((a,int(m.group(3),16),m.group(4),m.group(1)))
shift=0; out=[]
for a,sz,obj,nm in secs:
    off=a-0x08000000
    key=b[off:off+48]
    exp=off+shift
    p=-1
    for w in (0x60,0x400,0x2000,0x20000):
        p=r.find(key,max(0,exp-w),exp+w+48)
        if p>=0: break
    if p<0:
        out.append(f"  0x{off:06X} {obj:30s} .{nm:10s} size=0x{sz:X} NOMATCH (shift {shift})"); continue
    ns=p-off
    if ns!=shift:
        out.append(f"* 0x{off:06X} {obj:30s} .{nm:10s} size=0x{sz:X} shift {shift} -> {ns}")
        shift=ns
print('sections',len(secs),' shift end',shift)
print('\n'.join(out))
