import subprocess, re, json, collections, os
ELF='D:/Gba/recon/fomt_cn/hmcn.elf'
NM='C:/ARMGNU/bin/arm-none-eabi-nm.exe'
out = subprocess.run([NM,'--defined-only','--format=posix',ELF],capture_output=True,text=True).stdout
syms=[]
for line in out.splitlines():
    p=line.split()
    if len(p)<3: continue
    name,typ,addr=p[0],p[1],p[2]
    if typ not in 'tTwW': continue
    if 'gcc2_compiled' in name: continue
    syms.append((int(addr,16), name))
def comp(s,i):
    j=i
    while j<len(s) and s[j].isdigit(): j+=1
    if j==i: return None,i
    n=int(s[i:j])
    if j+n>len(s): return None,i
    return s[j:j+n], j+n
def parse_names(body):
    names=[]; i=0
    while True:
        n,j=comp(body,i)
        if not n: break
        names.append(n); i=j
    return names
def base_name(m):
    if m.startswith('_._'):
        names=parse_names(m[3:])
        if len(names)>=1: return names[0]+'_dtor'
        return 'dtor'
    if m.startswith('__'):
        names=parse_names(m[2:])
        if not names: return m
        cls=names[0]
        if len(names)==1: return cls+'_ctor'
        last=names[-1]
        if last==cls: return cls+'_ctor'
        return cls+'_'+last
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
    nm=c if cnt[c]==1 else '%s_%08X'%(c,a)
    final[a]=(nm,m)
print('ELF 符号: %d 个，其中 UTF 名字可读 %d' % (len(final), sum(1 for v in final.values() if not v[0].startswith('sub_'))))
# 合并进代码地图
OUT='D:/Gba/analysis/codemap'
rows=[]
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    rows.append([int(p[0],16), p[1], int(p[2]), int(p[3]), p[4], p[5]])
matched=0; overwritten=0
for r in rows:
    if r[0] in final:
        old=r[1]
        r[1]=final[r[0]][0]
        if not old.startswith('sub_'): overwritten+=1
        matched+=1
print('代码地图命中: %d / %d' % (matched, len(rows)))
print('  其中覆盖了原有语义名: %d' % overwritten)
named=[r for r in rows if not r[1].startswith(('sub_','get_','wrap_','thunk_'))]
auto=[r for r in rows if r[1].startswith(('get_','wrap_','thunk_'))]
unnamed=[r for r in rows if r[1].startswith('sub_')]
print('  语义命名: %d' % len(named))
print('  自动结构名: %d' % len(auto))
print('  仍未命名: %d' % len(unnamed))
with open(os.path.join(OUT,'functions.tsv'),'w') as fh:
    fh.write('addr\tname\tsize\tcallers\tcallees\tdata_refs\n')
    for r in rows:
        fh.write('%08X\t%s\t%d\t%d\t%s\t%s\n' % (r[0],r[1],r[2],r[3],r[4],r[5]))
with open(os.path.join(OUT,'code.sym'),'w') as fh:
    for r in rows: fh.write('%08X %s\n' % (r[0],r[1]))
with open(os.path.join(OUT,'elf_symbols.tsv'),'w') as fh:
    fh.write('addr\tname\tmangled\n')
    for a in sorted(final): fh.write('%08X\t%s\t%s\n' % (a,final[a][0],final[a][1]))
print()
print('=== 已命名的代表 ===')
for r in sorted(named,key=lambda x:-x[3])[:20]:
    print('  0x%08X %-42s callers=%d' % (r[0],r[1],r[3]))