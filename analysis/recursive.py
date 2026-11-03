import struct, os, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
CODE_END=0x0E7A40
OUT='D:/Gba/analysis/codemap'
def sx(v,bits):
    return v-(1<<bits) if v&(1<<(bits-1)) else v
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
def parse_switch(a):
    'a = mov pc,rN 的地址；返回 case 目标列表'
    o=a-0x08000000
    base=None
    for k in range(2,14,2):
        off=o-k
        if off<0: break
        h=rom[off]|(rom[off+1]<<8)
        if (h&0xF800)==0x4800:   # ldr rD,[pc,#imm]
            pc=(0x08000000+off+4)&~3
            lit=pc+((h&0xFF)*4)
            lo=lit-0x08000000
            if 0<=lo<CODE_END-4:
                v=struct.unpack_from('<I',rom,lo)[0]
                if 0x08000000<=v<0x08000000+CODE_END: base=v
            break
    if base is None: return []
    out=[]
    for i in range(1024):
        lo=base-0x08000000+i*4
        if lo<0 or lo>=CODE_END-4: break
        v=struct.unpack_from('<I',rom,lo)[0]
        if not (0x08000000<=v<0x08000000+CODE_END): break
        if v<base: break
        out.append(v)
    return out
def scan_func(entry):
    todo=[entry]; seen=set(); maxa=entry; ends=0
    while todo:
        a=todo.pop()
        while True:
            if a in seen or a<entry or a>=0x08000000+CODE_END: break
            seen.add(a); maxa=max(maxa,a)
            h=rom[a-0x08000000]|(rom[a-0x08000000+1]<<8)
            if h==0x4770 or (h&0xFF00)==0xBD00: ends+=1; break
            if (h&0xF800)==0xE000:
                t=a+4+sx(h&0x7FF,11)*2
                if entry<=t<0x08000000+CODE_END: todo.append(t)
                break
            if (h&0xFF87)==0x4687:
                for t in parse_switch(a):
                    if t not in seen: todo.append(t)
                ends+=1; break
            if (h&0xF800)==0xD000:
                t=a+4+sx(h&0xFF,8)*2
                if t not in seen: todo.append(t)
            a+=2
    return seen, maxa
# 1) 用全部 bl 目标做种子
bl=collections.Counter()
for i in range(0,CODE_END-4,2):
    t=blt(i)
    if t and 0x08000000<=t<0x08000000+CODE_END: bl[t]+=1
seeds=sorted(bl)
print('种子（bl 目标）: %d' % len(seeds))
ext={}
for s in seeds:
    seen,maxa=scan_func(s)
    ext[s]=(min(seen),maxa)
# 2) 合并重叠：若某函数体被另一个完全包含，则它可能是 case 块
own={}
for s,(a,b) in ext.items():
    for x in seeds:
        if x==s: continue
        if ext[x][0]<=a and b<=ext[x][1] and (ext[x][1]-ext[x][0])>(b-a):
            own[s]=x
            break
print('被其它函数体包含（疑似 case 块/内部标签）: %d' % len(own))
for s,c in list(own.items())[:10]:
    print('   0x%08X 属于 0x%08X' % (s,c))
print()
exts=sorted(ext.items(), key=lambda kv: kv[1][1]-kv[1][0])
print('=== 递归下降算出的最大 10 个 ===')
for s,(a,b) in exts[-10:][::-1]:
    callers=bl.get(s,0)
    print('   0x%08X  %6d B  callers=%d' % (s, b-a+2, callers))