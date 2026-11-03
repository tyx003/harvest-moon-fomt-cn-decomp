
import sys, struct, os
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image, ImageDraw
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
def render(i,palblk):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    b=[]
    for k in range(6):
        p=u32(o+k*4); d,_,_=decompress.unpack(rom,p & 0x1FFFFFF); b.append(d)
    tiles=b[0]; pal=b[palblk]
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
                        ci=pl*16+nib
                        if ci*2+1<len(pal):
                            c=pal[ci*2]|(pal[ci*2+1]<<8)
                            px[cx*8+tx,cy*8+ty]=((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3)
    return img
outdir='D:/Gba/analysis/palcmp'
os.makedirs(outdir,exist_ok=True)
ids=[0,5,29,36]
rows=[]
for i in ids:
    a=render(i,1); b=render(i,2)
    W=max(a.width,b.width); H=max(a.height,b.height)
    tile=Image.new('RGB',(W*2+30, H+30),(25,25,35))
    tile.paste(a,(5,25)); tile.paste(b,(W+20,25))
    dr=ImageDraw.Draw(tile)
    dr.text((5,6),'map %d  pal=block+0x04'%i,fill=(255,220,120))
    dr.text((W+20,6),'map %d  pal=block+0x08'%i,fill=(120,220,255))
    tile.save('%s/cmp_%02d.png'%(outdir,i))
    rows.append(tile)
print('ok', len(rows))
