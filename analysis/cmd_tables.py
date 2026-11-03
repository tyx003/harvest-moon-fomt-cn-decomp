import struct, collections, os
rom=open('D:/Gba/HMCN.gba','rb').read()
OUT='D:/Gba/analysis/codemap'
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
names={}
for line in open(os.path.join(OUT,'functions.tsv')):
    if line.startswith('addr'): continue
    p=line.rstrip('\n').split('\t')
    if len(p)>=2: names[int(p[0],16)]=p[1]
def case_calls(a, maxb=80):
    o=a-0x08000000; out=[]
    for i in range(o, min(o+maxb, len(rom)-4), 2):
        t=blt(i)
        if t and t not in out: out.append(t)
        h=rom[i]|(rom[i+1]<<8)
        if h==0x4770 or (h&0xFF00)==0xBD00: break
        if (h&0xF800)==0xE000: break
        if (h&0xFFFF)==0xE7FE: break
    return out
for tag, maxa, tbla, base in (('cmd562',0x08048E54,0x08048E58,0x1C),('cmd590',0x08045754,0x08045758,0x00)):
    n=u32(maxa)+1; tbl=u32(tbla)
    rows=[]; calls=collections.Counter()
    for i in range(n):
        t=u32(tbl+i*4)
        cs=case_calls(t)
        for c in cs: calls[c]+=1
        rows.append((i+base, t, cs))
    with open(os.path.join(OUT,tag+'.tsv'),'w',encoding='utf-8') as f:
        f.write('cmd\thandler\tcallees\n')
        for idx,t,cs in rows:
            f.write('%d\t%08X\t%s\n' % (idx,t,','.join(names.get(c,'%08X'%c) for c in cs)))
    print('=== %s: %d 条命令 ===' % (tag, n))
    print('   不同 handler: %d' % len(set(r[1] for r in rows)))
    print('   最常被 case 调用的函数:')
    for c,k in calls.most_common(8):
        print('      0x%08X %-24s %d 次' % (c, names.get(c,'?'), k))
    print()
print('已写出 cmd562.tsv / cmd590.tsv')