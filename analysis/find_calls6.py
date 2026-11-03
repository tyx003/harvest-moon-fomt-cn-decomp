
import struct, collections
rom=open('D:/Gba/HMCN.gba','rb').read()
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
calls=collections.defaultdict(list)
for i in range(0,0x0E7A40,2):
    t=blt(i)
    if t: calls[t].append(i)
print('寻找 400 字节内被调用 >=5 次的函数（可能是解压器）:')
for t,offs in sorted(calls.items()):
    offs=offs
    for k in range(len(offs)-4):
        if offs[k+4]-offs[k] <= 400:
            print('  目标 0x%08X 在 0x%08X..0x%08X 被调用 %d 次' % (t,0x08000000+offs[k],0x08000000+offs[k+4],5))
            break
