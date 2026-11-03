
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
# 找包含 0x080B3164 的函数起点
target=0x080B3164
off=target-0x08000000
start=None
for j in range(off, off-0x600, -2):
    h=rom[j]|(rom[j+1]<<8)
    if (h&0xF800)==0xB500 and (h&0xFF)==0xF0:  # push {r4-r7,lr} 等
        start=0x08000000+j; break
print('函数起点: %s' % hex(start) if start else '未找到')
if start:
    callers=[0x08000000+i for i in range(0,0x0E7A40,2) if blt(i)==start]
    print('调用者 %d 个: %s' % (len(callers),[hex(x) for x in callers[:15]]))
