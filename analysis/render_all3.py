
import sys, struct, os
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image, ImageDraw
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
OUT='D:/Gba/analysis/maps'
os.makedirs(OUT,exist_ok=True)
NAMES={0:'mothers_hill',1:'beach',2:'farm',3:'forest',4:'church_rear',5:'north_town',6:'rose_square',
       7:'south_town',8:'hill_peak',15:'shop_interior',29:'player_house',58:'spring_mine'}
def build(i):
    o=T+i*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    if not (4<=w<=400 and 4<=h<=400): return None
    b=[]
    for k in range(6):
        p=u32(o+k*4)
        try: d,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
        except Exception: return None
        b.append(d)
    if len(b[0])<32*1024: return None
    if len(b[3])<w*h*2 or len(b[4])<w*h*2 or len(b[5])<w*h*2: return None
    tiles=b[0]; pal=b[1]
    # 预解码所有瓦片为 RGB 行
    tc=len(tiles)//32
    timg=[]
    for t in range(tc):
        base=t*32
        rows=[]
        for ty in range(8):
            r=[]
            for tx in range(8):
                byte=tiles[base+ty*4+tx//2]
                r.append((byte>>4) if (tx&1) else (byte&0xF))
            rows.append(r)
        timg.append(rows)
    img=Image.new('RGB',(w*8,h*8),(0,0,0))
    px=img.load()
    for d,L in ((b[3],0),(b[4],1),(b[5],2)):
        vals=struct.unpack_from('<%dH'%(w*h), d, 0)
        for cy in range(h):
            row=cy*w; py0=cy*8
            for cx in range(w):
                v=vals[row+cx]
                if v==0x03FF: continue
                ti=v & 0x3FF
                if ti>=tc: continue
                pl=(v>>12)&0xF
                hf=(v>>10)&1; vf=(v>>11)&1
                tr=timg[ti]
                px0=cx*8
                for ty in range(8):
                    sy = 7-ty if vf else ty
                    r=tr[sy]
                    for tx in range(8):
                        sx = 7-tx if hf else tx
                        nib=r[sx]
                        if nib==0 and L>0: continue
                        ci=pl*16+nib
                        if ci*2+1 < len(pal):
                            c=pal[ci*2]|(pal[ci*2+1]<<8)
                            px[px0+tx, py0+ty]=((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3)
    nm=NAMES.get(i,'')
    fn='%s/map_%02d%s.png'%(OUT,i,('_'+nm) if nm else '')
    img.save(fn)
    return fn,w,h
done=[]
for i in range(64):
    r=build(i)
    if r: done.append((i,)+r)
print('RENDERED %d maps' % len(done))
import json
json.dump([{'id':i,'w':w,'h':h,'file':fn} for i,fn,w,h in done], open(OUT+'/index.json','w'), indent=1)
print('ok')
