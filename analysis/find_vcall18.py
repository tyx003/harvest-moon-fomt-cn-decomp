
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
CALLV={0x080D30C8,0x080D30CC,0x080D30D0,0x080D30D4}
res=[]
for i in range(0,0x0E7A40,2):
    h=rom[i]|(rom[i+1]<<8)
    if (h&0xFFC7)==0x6900:      # ldr rX,[rY,#0x18]
        for j in range(2,10,2):
            t=blt(i+j)
            if t in CALLV:
                res.append((0x08000000+i,h,t))
                break
print('通过 vtable+0x18 的虚调用: %d 处' % len(res))
for a,h,t in res[:30]:
    print('   0x%08X  (insn 0x%04X)  -> bl 0x%08X' % (a,h,t))
