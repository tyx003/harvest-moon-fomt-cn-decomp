b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
n=len(r)
CH=1<<20
mism=[]
for s in range(0,n,CH):
    e=min(n,s+CH)
    x=r[s:e]; y=b[s+124:s+124+(e-s)]
    if x==y: continue
    # find differing positions inside chunk
    for i in range(e-s):
        if x[i]!=y[i]: mism.append(s+i)
print('mismatches under +124 shift:',len(mism))
if mism:
    print('first',hex(mism[0]),'last',hex(mism[-1]))
    # cluster
    cl=[]; s=mism[0]; p=mism[0]
    for m in mism[1:]:
        if m-p>64: cl.append((s,p)); s=m
        p=m
    cl.append((s,p))
    print('clusters',len(cl))
    for a,z in cl[:40]: print(f'  0x{a:06X}-0x{z:06X}')
