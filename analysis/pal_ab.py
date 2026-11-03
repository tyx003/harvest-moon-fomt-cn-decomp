
import sys, struct, os
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
def render(i,pal_idx,out):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    b=[]
    for k in range(6):
        p=u32(o+k*4); d,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(d)
    tiles=b[0]; pal=b[pal_idx]
    img=Image.new('RGB',(w*8,h*8),(0,0,0)); px=img.load()
    for L,li in ((0,3),(1,4),(2,5)):
        vals=[struct.unpack_from('<H',b[li],j*2)[0] for j in range(w*h)]
        for cy in range(h):
            for cx in range(w):
                v=vals[cy*w+cx]
                if v==0x03FF: continue
                ti=v&0x3FF; pl=(v>>12)&0xF
                hf=(v>>10)&1; vf=(v>>11)&1
                base=ti*32
                for ty in range(8):
                    for tx in range(8):
                        sx=7-tx if hf else tx; sy=7-ty if vf else ty
                        byte=tiles[base+sy*4+sx//2]
                        nib=(byte>>4) if (sx&1) else (byte&0xF)
                        if nib==0 and L>0: continue
                        ci=pl*16+nib
                        if ci*2+1<len(pal):
                            c=pal[ci*2]|(pal[ci*2+1]<<8)
                            px[cx*8+tx,cy*8+ty]=((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3)
    img.save(out); return w,h
# 并排对比
ids=[0,29,36,44]
tiles=[]
for i in ids:
    a='D:/Gba/analysis/maps/_ab_%02d_p1.png'%i
    b='D:/Gba/analysis/maps/_ab_%02d_p2.png'%i
    render(i,1,a); render(i,2,b)
    print('map',i,'ok')
