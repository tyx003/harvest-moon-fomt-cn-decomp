import struct, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
CODE_END=0x0E7A40
def sx(v,bits): return v-(1<<bits) if v&(1<<(bits-1)) else v
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
bl=collections.Counter()
for i in range(0,CODE_END-4,2):
    t=blt(i)
    if t and 0x08000000<=t<0x08000000+CODE_END: bl[t]+=1
BL=set(bl)
MAXV=0x8000
def parse_switch(a, lo, hi):
    o=a-0x08000000; base=None
    for k in range(2,14,2):
        off=o-k
        if off<0: break
        h=rom[off]|(rom[off+1]<<8)
        if (h&0xF800)==0x4800:
            pc=(0x08000000+off+4)&~3
            lit=pc+((h&0xFF)*4); lo2=lit-0x08000000
            if 0<=lo2<CODE_END-4:
                v=struct.unpack_from('<I',rom,lo2)[0]
                if 0x08000000<=v<0x08000000+CODE_END: base=v
            break
    if base is None: return []
    out=[]
    for i in range(1024):
        lo2=base-0x08000000+i*4
        if lo2<0 or lo2>=CODE_END-4: break
        v=struct.unpack_from('<I',rom,lo2)[0]
        if not (lo<=v<hi): break
        out.append(v)
    return out
def scan(entry):
    todo=[entry]; seen=set(); maxa=entry
    hi=entry+MAXV
    while todo:
        a=todo.pop()
        while True:
            if a in seen or a<entry or a>=hi or a>=0x08000000+CODE_END: break
            if len(seen)>MAXV//2: break
            seen.add(a); maxa=max(maxa,a)
            h=rom[a-0x08000000]|(rom[a-0x08000000+1]<<8)
            if h==0x4770 or (h&0xFF00)==0xBD00: break
            if (h&0xF800)==0xE000:
                t=a+4+sx(h&0x7FF,11)*2
                if entry<=t<hi and t not in BL: todo.append(t)
                break
            if (h&0xFF87)==0x4687:
                for t in parse_switch(a, entry, hi):
                    if t not in seen: todo.append(t)
                break
            if (h&0xF800)==0xD000:
                t=a+4+sx(h&0xFF,8)*2
                if entry<=t<hi and t not in seen: todo.append(t)
            a+=2
    return seen, maxa
ext={}
for s in sorted(BL):
    seen,maxa=scan(s)
    ext[s]=(min(seen) if seen else s, maxa)
print('新算出的体量 >8KB:', sum(1 for a,b in ext.values() if b-a>8000))
for s,(a,b) in sorted(ext.items(), key=lambda kv:-(kv[1][1]-kv[1][0]))[:8]:
    print('   0x%08X %6d B callers=%d' % (s,b-a+2,bl.get(s,0)))
# 被包含的入口
inner=[]
for s in sorted(BL):
    a,b=ext[s]
    for x in sorted(BL):
        if x==s: continue
        ax,bx=ext[x]
        if ax<=a and b<=bx and (bx-ax)>(b-a)+2:
            inner.append((s,x)); break
print()
print('被完全包含的入口（疑似 case 块）: %d' % len(inner))
for s,x in inner[:10]: print('   0x%08X ∈ 0x%08X' % (s,x))