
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
callers=[i for i in range(0,0x0E7A40,2) if blt(i)==0x080A40D0]
def near(off,val,span=0x400):
    pat=struct.pack('<I',val)
    lo=max(0,off-span); hi=min(len(rom)-4,off+span)
    return rom.find(pat,lo,hi)>=0
print('GetMapEntry 调用点中，附近引用 PAL/VRAM 的:')
for off in callers:
    p=near(off,0x05000000); v=near(off,0x06000000)
    if p or v:
        print('  0x%08X  PAL=%s VRAM=%s' % (0x08000000+off,p,v))
