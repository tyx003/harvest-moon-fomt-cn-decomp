
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
def get(i):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    blk=[]
    for k in range(6):
        p=u32(o+k*4)
        d,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
        blk.append(d)
    return w,h,blk
def render(i):
    w,h,b=get(i)
    tiles=b[0]; pal=b[1]; tmap=b[3]
    img=Image.new('RGB',(w*8,h*8),(0,0,0))
    px=img.load()
    maxidx=0
    for cy in range(h):
        for cx in range(w):
            v=struct.unpack_from('<H',tmap,(cy*w+cx)*2)[0]
            ti=v & 0x3FF
            pl=(v>>12)&0xF
            if ti>maxidx: maxidx=ti
            base=ti*32
            for ty in range(8):
                for tx in range(8):
                    byte=tiles[base+ty*4+tx//2]
                    nib=(byte>>4) if (tx&1) else (byte&0xF)
                    ci=pl*16+nib
                    if ci*2+1 < len(pal):
                        c=pal[ci*2]|(pal[ci*2+1]<<8)
                        r=(c&0x1F)<<3; g=((c>>5)&0x1F)<<3; bb=((c>>10)&0x1F)<<3
                        px[cx*8+tx, cy*8+ty]=(r,g,bb)
    print('地图 %d: %dx%d  最大瓦片索引=%d  size=%dx%d' % (i,w,h,maxidx,w*8,h*8))
    img.save('D:/Gba/analysis/maps/map_%03d.png'%i)
    return img
import os
os.makedirs('D:/Gba/analysis/maps',exist_ok=True)
for i in (5,):
    render(i)
print('done')
