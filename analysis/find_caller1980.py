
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
hits=[0x08000000+i for i in range(0,0x0E7A40,2) if blt(i)==0x08019980]
print('调用 0x08019980: %d 处' % len(hits))
for h in hits: print('   0x%08X' % h)
# 也看谁把 0x08019981 当函数指针用
def find(v):
    out=[];i=0;pat=struct.pack('<I',v)
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
print()
print('指针 0x08019981 出现:', [hex(x) for x in find(0x08019981)])
