
import sys, struct, os
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image, ImageDraw
d=open('D:/Gba/mGBA-0.10.3-win64/BG Pal hospital.pal','rb').read()
GLOBAL0=[]
for i in range(16):
    o=0x18+i*4
    r,g,b=d[o],d[o+1],d[o+2]
    GLOBAL0.append(((r>>3)&0x1F)|(((g>>3)&0x1F)<<5)|(((b>>3)&0x1F)<<10))
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
def col(c):
    return ((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3)
def render(i,out):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    b=[]
    for k in range(6):
        p=u32(o+k*4); x,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(x)
    tiles=b[0]
    mapal=[struct.unpack_from('<H',b[1],j*2)[0] for j in range(240)]
    img=Image.new('RGB',(w*8,h*8),(0,0,0)); px=img.load()
    for li,L in ((3,0),(4,1),(5,2)):
        vals=struct.unpack_from('<%dH'%(w*h), b[li], 0)
        for cy in range(h):
            for cx in range(w):
                v=vals[cy*w+cx]
                if v==0x03FF: continue
                ti=v&0x3FF; pl=(v>>12)&0xF
                hf=(v>>10)&1; vf=(v>>11)&1
                base=ti*32
                if base+32>len(tiles): continue
                for ty in range(8):
                    for tx in range(8):
                        sx=7-tx if hf else tx; sy=7-ty if vf else ty
                        byte=tiles[base+sy*4+sx//2]
                        nib=(byte>>4) if (sx&1) else (byte&0xF)
                        if nib==0 and L>0: continue
                        if pl==0: c=GLOBAL0[nib]
                        else:
                            k=(pl-1)*16+nib
                            if k>=240: continue
                            c=mapal[k]
                        px[cx*8+tx,cy*8+ty]=col(c)
    img.save(out)
os.makedirs('D:/Gba/analysis/maps3',exist_ok=True)
for i in (0,5,29,36):
    render(i,'D:/Gba/analysis/maps3/map_%02d.png'%i)
print('ok')
