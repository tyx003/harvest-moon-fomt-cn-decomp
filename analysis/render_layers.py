
import sys, struct, os
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
def render(i,out):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    b=[]
    for k in range(6):
        p=u32(o+k*4)
        d,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
        b.append(d)
    tiles=b[0]; pal=b[1]
    layers=[b[3],b[4],b[5]]
    img=Image.new('RGBA',(w*8,h*8),(0,0,0,255))
    px=img.load()
    for L,d in enumerate(layers):
        for cy in range(h):
            row=cy*w
            for cx in range(w):
                v=struct.unpack_from('<H',d,(row+cx)*2)[0]
                if v==0x03FF: continue
                ti=v & 0x3FF; pl=(v>>12)&0xF
                hf=(v>>10)&1; vf=(v>>11)&1
                base=ti*32
                for ty in range(8):
                    for tx in range(8):
                        sx = 7-tx if hf else tx
                        sy = 7-ty if vf else ty
                        byte=tiles[base+sy*4+sx//2]
                        nib=(byte>>4) if (sx&1) else (byte&0xF)
                        if nib==0 and L>0: continue
                        ci=pl*16+nib
                        if ci*2+1 < len(pal):
                            c=pal[ci*2]|(pal[ci*2+1]<<8)
                            px[cx*8+tx, cy*8+ty]=(((c&0x1F)<<3),((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3,255)
    img.convert('RGB').save(out)
    return w,h
os.makedirs('D:/Gba/analysis/maps',exist_ok=True)
w,h=render(5,'D:/Gba/analysis/maps/map_05_north_town_3layer.png')
print('地图 5 三层叠加: %dx%d -> %dx%d' % (w,h,w*8,h*8))
