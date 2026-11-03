
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
o=T+0*0x28
b=[]
for k in range(6):
    p=u32(o+k*4); d,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(d)
pal=b[1]; tiles=b[0]
print('调色板 1 全部 16 色:')
for j in range(16):
    c=struct.unpack_from('<H',pal,(1*16+j)*2)[0]
    print('   %2d: 0x%04X  RGB=(%d,%d,%d)' % (j,c,(c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3))
print()
print('瓦片 747 的像素（低4位）:')
base=747*32
for ty in range(8):
    row=''
    for tx in range(8):
        byte=tiles[base+ty*4+tx//2]
        nib=(byte>>4) if (tx&1) else (byte&0xF)
        row+='%X '%nib
    print('   '+row)
