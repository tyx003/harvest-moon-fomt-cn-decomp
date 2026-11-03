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
# 在 0x0801A000-0x0801B300 里，找每个 bl <spawn> 前最近的 0x1Dxx 字面量
res=[]
for i in range(0x01A000,0x01B300,2):
    t=blt(i)
    if not t: continue
    if not (0x08035800<=t<0x08037000): continue
    # 往前找 ldr r1,[pc,#imm] 且字面量在 0x1D00-0x2200
    off=None
    for k in range(2,24,2):
        j=i-k
        if j<0: break
        h=rom[j]|(rom[j+1]<<8)
        if (h&0xF800)==0x4800:
            pc=(0x08000000+j+4)&~3
            lit=pc+((h&0xFF)*4); lo=lit-0x08000000
            if 0<=lo<len(rom)-4:
                v=u32(lit)
                if 0x1D00<=v<0x2300: off=v; break
    res.append((0x08000000+i, t, off))
print('调度块数: %d' % len(res))
for k,(a,t,off) in enumerate(res):
    idx = (off-0x1D44)//0x14 if off else None
    print('  #%2d  0x%08X  spawn=0x%08X  off=0x%X  idx=%s' % (k,a,t,off if off else 0,idx))