import re,sys
b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
MAP=r'D:\Gba\ref\fomt\fomt.map'
lines=open(MAP,encoding='utf-8',errors='replace').read().splitlines()
obj=sys.argv[1]
start=0
for a,sz,o,nm in []:
    pass
# collect symbol list for the object: after " obj(.text)" marker until next " xxx.o(.text)" marker
i=0; syms=[]
while i<len(lines):
    if re.match(r'\s'+re.escape(obj)+r'\(\.text\)',lines[i]):
        j=i+1
        while j<len(lines) and not re.match(r'\s\S+\.o\(\.\w+\)',lines[j]):
            m=re.match(r'\s+0x([0-9a-f]{8})\s+(\S+)$',lines[j])
            if m: syms.append((int(m.group(1),16),m.group(2)))
            j+=1
        break
    i+=1
syms.sort()
# determine starting shift by matching first symbol against retail with same-offset assumption
def find_retail(off, keylen, shift):
    key=b[off:off+keylen]
    if len(key)<keylen: return None
    exp=off+shift
    for w in (0x100,0x800,0x4000):
        p=r.find(key,max(0,exp-w),exp+w+keylen)
        if p>=0: return p
    return None
first=find_retail(syms[0][0],24,0)
shift=0 if first is None else first-syms[0][0]
print(f"object {obj}: first sym {syms[0][1]} shift={shift}")
prev_name=None
for k,(a,name) in enumerate(syms):
    off=a-0x08000000
    keylen=min(24,(syms[k+1][0]-a) if k+1<len(syms) else 24)
    p=find_retail(off,keylen,shift)
    if p is None:
        print(f"  CHANGED 0x{off:06X} {name}")
        continue
    ns=p-off
    if ns!=shift:
        print(f"  SHIFT {shift}->{ns} at 0x{off:06X} {name}")
        shift=ns
print('final shift',shift)
