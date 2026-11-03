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
print('符号数:', len(syms))
def comp(s,i):
    j=i
    while j<len(s) and s[j].isdigit(): j+=1
    if j==i: return None,i
    n=int(s[i:j])
    if j+n>len(s): return None,i
    return s[j:j+n], j+n
PRIM={'c':'char','s':'short','i':'int','l':'long','x':'long long','b':'bool','f':'float','d':'double','e':'...','v':'','w':'wchar_t','r':'long double','u':'unsigned'}
def ptype(s,i):
    if i>=len(s): return '',i
    c=s[i]
    if c=='P': t,i=ptype(s,i+1); return t+'*',i
    if c=='R': t,i=ptype(s,i+1); return t+'&',i
    if c=='U': t,i=ptype(s,i+1); return 'unsigned '+t,i
    if c=='S': t,i=ptype(s,i+1); return 'signed '+t,i
    if c=='C': t,i=ptype(s,i+1); return t+' const',i
    if c=='V': t,i=ptype(s,i+1); return t+' volatile',i
    if c in PRIM: return PRIM[c],i+1
    if c.isdigit():
        n,i2=comp(s,i)
        return (n or '?'),i2
    return '?',i+1
def demangle(m):
    if m.endswith('_gp'): return m
    if m.startswith('_._'):
        body=m[3:]
        n,i=comp(body,0)
        if n and (n.startswith('A') or n.startswith('Unk')) and body[i:].find('G')!=0:
            return n+'::~'+n
        n2,i2=comp(body,i) if n else (None,i)
        if n2: return n+'::~'+n2
        return (n or m)+'::~'+(n or '')
    if m.startswith('__'):
        body=m[2:]
        names=[]; i=0
        while True:
            n,j=comp(body,i)
            if not n: break
            names.append(n); i=j
        if not names: return m
        cls=names[0]
        if len(names)==1:
            kind='ctor' if cls[0].isupper() else 'func'
            return (cls+'::'+cls) if kind=='ctor' else cls
        return cls+'::'+names[-1]
    return m
def clean(d):
    s=d.replace('::~','_dtor_').replace('::','_')
    s=re.sub(r'[^A-Za-z0-9_]','',s)
    return s or 'sym'
res=[]
for a,m in syms:
    d=demangle(m)
    res.append((a,m,d,clean(d)))
cnt=collections.Counter(r[3] for r in res)
final=[]
for a,m,d,c in res:
    nm=c if cnt[c]==1 else '%s_%08X'%(c,a)
    final.append((a,m,d,nm))
print()
for a,m,d,nm in final[:20]: print('  0x%08X  %-34s -> %s' % (a,m,nm))
print()
named=sum(1 for _,_,d,_ in final if d!=_)
print('可读名: %d / %d' % (named,len(final)))
json.dump([[a,m,d,n] for a,m,d,n in final], open('D:/Gba/analysis/_elf_syms.json','w'))