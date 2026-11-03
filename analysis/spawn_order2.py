import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
calls=[i for i in range(0,0x0E7A40,2) if blt(i)==0x08034A80]
out=[]
for i in calls:
    st=None
    for j in range(i, i-48, -2):
        if j<0: break
        h=rom[j]|(rom[j+1]<<8)
        if (h&0xFE00)==0xB400:
            st=0x08000000+j; break
    info=0
    if st:
        for k in range(st-0x08000000, i, 2):
            h=rom[k]|(rom[k+1]<<8)
            if (h&0xF800)==0x4800:
                pc=(0x08000000+k+4)&~3
                lit=pc+((h&0xFF)*4); lo=lit-0x08000000
                if 0<=lo<len(rom)-4:
                    v=u32(lit)
                    if 0x080F0000<=v<0x08120000: info=v; break
    out.append((st,i,info))
out=[x for x in out if x[0]]
print('NPC 生成函数（按代码顺序）:' % ())
for idx,(st,call,info) in enumerate(out):
    mark='  <== 候选A' if info==0x080F2C64 else ''
    print('  #%2d  函数 0x%08X  ScheduleInfo 0x%08X%s' % (idx, st, info, mark))