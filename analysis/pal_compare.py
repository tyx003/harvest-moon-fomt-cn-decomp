
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
d=open('D:/Gba/mGBA-0.10.3-win64/BG Pal hospital.pal','rb').read()
print('文件长度 %d' % len(d))
# RIFF PAL: 0x18 头, 之后 256*4 RGBA
cols=[]
for i in range(256):
    o=0x18+i*4
    if o+4>len(d): break
    r,g,b,a=d[o],d[o+1],d[o+2],d[o+3]
    cols.append((r,g,b))
print('前 16 色 (bank0):')
for i,(r,g,b) in enumerate(cols[:16]):
    print('   %2d: RGB(%3d,%3d,%3d)  -> 5bit 0x%04X' % (i,r,g,b,((r>>3)&0x1F)|(((g>>3)&0x1F)<<5)|(((b>>3)&0x1F)<<10)))
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
T=0x08105A24
o=T+29*0x28
for blk,name in ((1,'+0x04'),(2,'+0x08')):
    p=u32(o+blk*4)
    dd,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
    g0=[struct.unpack_from('<H',dd,j*2)[0] for j in range(16)]
    print()
    print('ROM 地图29 %s (0x%08X) bank0: %s' % (name,p,[hex(x) for x in g0]))
