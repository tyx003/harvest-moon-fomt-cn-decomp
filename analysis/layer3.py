import subprocess, re, collections, os
ELF='D:/Gba/recon/fomt_cn/hmcn.elf'
NM='C:/ARMGNU/bin/arm-none-eabi-nm.exe'
out = subprocess.run([NM,'--defined-only','--format=posix',ELF],capture_output=True,text=True).stdout
syms=[]
for line in out.splitlines():
    p=line.split()
    if len(p)<3: continue
    if p[1] not in 'tTwW': continue
    if 'gcc2_compiled' in p[0]: continue
    syms.append((int(p[2],16), p[0]))
def comp(s,i):
    j=i
    while j<len(s) and s[j].isdigit(): j+=1
    if j==i: return None,i
    n=int(s[i:j])
    if j+n>len(s): return None,i
    return s[j:j+n], j+n
def names_of(s):
    out=[]; i=0
    while True:
        n,j=comp(s,i)
        if not n: break
        out.append(n); i=j
    return out
def base_name(m):
    if m.startswith('_._'):
        ns=names_of(m[3:])
        if ns: return ns[0]+'_dtor'
        return 'dtor'
    if m.startswith('__'):
        body=m[2:]
        if '__' in body:
            left,right=body.split('__',1)
            ns=names_of(right)
            if ns: return ns[0]+'_'+left
            return left
        ns=names_of(body)
        if not ns: return m
        if len(ns)==1: return ns[0]+'_ctor'
        return ns[0]+'_'+ns[1]
    if '__' in m[2:]:
        left,right=m.split('__',1)
        ns=names_of(right)
        if ns: return ns[0]+'_'+left
        return left
    return m
def clean(m):
    s=base_name(m)
    s=re.sub(r'[^A-Za-z0-9_]','_',s)
    s=re.sub(r'_+','_',s).strip('_')
    return s or 'sym'
raw=[(a,clean(m),m) for a,m in syms]
cnt=collections.Counter(c for _,c,_ in raw)
final={}
for a,c,m in sorted(raw):
    final[a]=(c if cnt[c]==1 else '%s_%08X'%(c,a), m)
# 写回地图
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    while len(p)<6: p.append('')
    rows.append([int(p[0],16),p[1],int(p[2]),int(p[3]),p[4],p[5]])
L1={}
for line in open(os.path.join(OUT,'names_layer1.sym')):
    q=line.split()
    if len(q)==2: L1[int(q[0],16)]=q[1]
for r in rows:
    if r[0] in final: r[1]=final[r[0]][0]
    if r[0] in L1 and r[1].startswith(('sub_','func_')): r[1]=L1[r[0]]
with open(os.path.join(OUT,'functions.tsv'),'w') as fh:
    fh.write('addr\tname\tsize\tcallers\tcallees\tdata_refs\n')
    for r in rows: fh.write('%08X\t%s\t%d\t%d\t%s\t%s\n' % tuple(r))
with open(os.path.join(OUT,'code.sym'),'w') as fh:
    for r in rows: fh.write('%08X %s\n' % (r[0],r[1]))
with open(os.path.join(OUT,'elf_symbols.tsv'),'w') as fh:
    fh.write('addr\tname\tmangled\n')
    for a in sorted(final): fh.write('%08X\t%s\t%s\n' % (a,final[a][0],final[a][1]))
# 模块
groups=collections.defaultdict(list)
for r in rows:
    n=r[1]
    if n.startswith(('sub_','func_','get_','wrap_','thunk_')): continue
    c=n.rsplit('_',1)[0] if n.endswith(('_ctor','_dtor')) else n.split('_')[0]
    groups[c].append(r)
print('模块数: %d, 归类函数: %d' % (len(groups), sum(len(v) for v in groups.values())))
print()
for c,ms in sorted(groups.items(), key=lambda kv:-len(kv[1]))[:28]:
    print('  %-20s %3d  %s' % (c, len(ms), [hex(m[0]) for m in sorted(ms,key=lambda x:x[0])][:4]))
with open(os.path.join(OUT,'modules.tsv'),'w') as fh:
    fh.write('module\tcount\taddrs\n')
    for c,ms in sorted(groups.items(), key=lambda kv:-len(kv[1])):
        fh.write('%s\t%d\t%s\n' % (c,len(ms),','.join('%08X'%m[0] for m in sorted(ms,key=lambda x:x[0]))))