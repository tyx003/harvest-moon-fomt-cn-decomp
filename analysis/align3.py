import re, json, bisect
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
anchors=sorted((a,int(re.fullmatch(r'func_([0-9A-Fa-f]{8})',n).group(1),16)) for a,sz,t,n in syms if t in ('T','t') and re.fullmatch(r'func_([0-9A-Fa-f]{8})',n))
ad=[x[0] for x in anchors]
def seq(buf,addr,n=4):
    out=[]
    for i in md.disasm(buf[addr-BASE:addr-BASE+80],addr):
        out.append(i.mnemonic)
        if len(out)>=n: break
    return out
def delta_at(a):
    i=bisect.bisect_right(ad,a)-1
    return anchors[i][1]-anchors[i][0] if i>=0 else 0
res=[];fail=[]
for a,sz,t,n in syms:
    if t not in ('T','t') or not (0x080000C0<=a<0x080E7A40): continue
    if re.fullmatch(r'func_[0-9A-Fa-f]{8}',n): continue
    s1=seq(build,a)
    if len(s1)<2: fail.append((a,n)); continue
    d=delta_at(a); est=a-d
    found=None
    for cand in range(est-0x100, est+0x102, 2):
        if not (0<=cand-BASE<len(retail)): continue
        s2=seq(retail,cand)
        k=min(len(s1),len(s2))
        if k>=2 and s1[:k]==s2[:k]:
            found=(cand,cand-a); break
    if found: res.append((a,found[0],found[1],n))
    else: fail.append((a,n))
print('matched',len(res),'failed',len(fail))
json.dump(res,open(r'D:\Gba\analysis\src_addr_map.json','w'))
for r in res[:6]: print(f"  {r[0]:08X} -> {r[1]:08X} d={r[2]:+#x} {r[3]}")
