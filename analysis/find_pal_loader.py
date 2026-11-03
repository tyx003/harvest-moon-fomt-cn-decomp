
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
pal=[]
for i in range(0,0x0E7A40-4,2):
    a=rom[i]|(rom[i+1]<<8); b=rom[i+2]|(rom[i+3]<<8)
    for r in range(8):
        if a==(0x2000|(r<<8)|0xA0) and b==(0x0000|(19<<6)|(r<<3)|r):
            pal.append(i)
print('调色板 RAM 构造点 %d 个' % len(pal))
for off in pal:
    found=[]
    for k in range(off-0x600, off+0x600, 2):
        if k<0 or k+4>len(rom): continue
        if blt(k)==0x080A40D0: found.append(k)
    if found:
        print('  0x%08X 附近有 GetMapEntry 调用: %s' % (0x08000000+off,[hex(0x08000000+x) for x in found]))
