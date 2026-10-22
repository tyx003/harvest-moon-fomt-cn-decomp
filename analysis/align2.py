import re, json
import capstone
BASE=0x08000000
build=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
retail=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
md=capstone.Cs(capstone.CS_ARCH_ARM,capstone.CS_MODE_THUMB)
syms=[]
for line in open(r'D:\Gba\analysis\usa_symbols.txt'):
    p=line.split()
    if len(p)==4: syms.append((int(p[0],16),int(p[1],16),p[2],p[3]))
    elif len(p)==3: syms.append((int(p[0],16),0,p[1],p[2]))
anchors=[]
for a,sz,t,n in syms:
    if t in ('T','t'):
        m=re.fullmatch(r'func_([0-9A-Fa-f]{8})',n)
        if m: anchors.append((a,int(m.group(1),16)))
anchors.sort()
deltas=sorted(set(r-a for a,r in anchors))
print('unique deltas',[hex(d) for d in deltas])
def seq(buf,addr,n=6):
    out=[]
    for i in md.disasm(buf[addr-BASE:addr-BASE+120],addr):
        out.append(i.mnemonic)
        if len(out)>=n: break
    return out
cache={}
def sig(buf,a):
    k=(buf is build,a)
    if k not in cache: cache[k]=seq(buf,a)
    return cache[k]
res=[];fail=[]
for a,sz,t,n in syms:
    if t not in ('T','t') or not (0x080000C0<=a<0x080E7A40): continue
    if re.fullmatch(r'func_[0-9A-Fa-f]{8}',n): continue
    s1=sig(build,a)
    if len(s1)<2: fail.append((a,n,'short')); continue
    best=None
    # try deltas from nearest anchor outward
    import bisect
    i=bisect.bisect_right([x[0] for x in anchors],a)-1
    order=[]
    if i>=0: order.append(anchors[i][1]-anchors[i][0])
    for d in deltas:
        if d not in order: order.append(d)
    for d in order:
        c=a-d
        if not (0<=c-BASE<len(retail)): continue
        s2=sig(retail,c)
        k=min(len(s1),len(s2))
        if k>=2 and s1[:k]==s2[:k]:
            best=(c,d); break
    if best: res.append((a,best[0],best[1],n))
    else: fail.append((a,n,'nomatch'))
print('matched',len(res),'failed',len(fail))
json.dump(res,open(r'D:\Gba\analysis\src_addr_map.json','w'))
for r in res[:10]: print(f"  {r[0]:08X} -> {r[1]:08X} d={r[2]:+#x} {r[3]}")
