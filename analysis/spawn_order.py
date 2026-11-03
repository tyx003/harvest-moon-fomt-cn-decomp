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
# 每个 ctor 调用点 -> 往前找函数入口（bx lr / pop pc 之后）
calls=[i for i in range(0,0x0E7A40,2) if blt(i)==0x08034A80]
starts=[]
for i in calls:
    st=None
    for j in range(i-2, max(i-40,0), -2):
        h=rom[j]|(rom[j+1]<<8)
        if h==0x4770 or (h&0xFF00)==0xBD00:
            st=0x08000000+j+2; break
    if st: starts.append((st,i))
print('生成函数入口: %d' % len(starts))
# 每个生成函数里引用的 ScheduleInfo
for st,call in starts:
    info=None
    for k in range(st-0x08000000, min(call-0x08000000, st-0x08000000+0x40), 2):
        h=rom[k]|(rom[k+1]<<8)
        if (h&0xF800)==0x4800:
            pc=(0x08000000+k+4)&~3
            lit=pc+((h&0xFF)*4); lo=lit-0x08000000
            if 0<=lo<len(rom)-4:
                v=u32(lit)
                if 0x080F0000<=v<0x08120000: info=v; break
    print('  0x%08X -> ScheduleInfo 0x%08X' % (st, info if info else 0))