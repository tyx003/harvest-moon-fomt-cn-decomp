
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
def find(v):
    out=[];i=0;pat=struct.pack('<I',v)
    while True:
        i=rom.find(pat,i)
        if i<0: break
        out.append(0x08000000+i); i+=1
    return out
print('指针 0x0803FFB8 数据引用:', [hex(x) for x in find(0x0803FFB8)])
print('指针 0x0803FFB9 数据引用:', [hex(x) for x in find(0x0803FFB9)])
hits=[0x08000000+i for i in range(0,0x0E7A40,2) if blt(i)==0x0803FFB8]
print('BL 调用 0x0803FFB8:', [hex(x) for x in hits[:10]])
print()
print('检查 0x08043BD4 那个函数的 loc 来源')
print('  0x08043BEC 的 u32 = 0x%08X' % struct.unpack_from('<I',rom,0x08043BEC-0x08000000)[0])
