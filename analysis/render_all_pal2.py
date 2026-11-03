
import sys, struct, os, json
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
from PIL import Image, ImageDraw
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24
OUT='D:/Gba/analysis/maps2'
os.makedirs(OUT,exist_ok=True)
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
    if len(b[0])<32*1024 or len(b[5])<w*h*2: return None
    tiles=b[0]; pal=b[2]
    tc=len(tiles)//32
    timg=[]
    for t in range(tc):
        base=t*32; rows=[]
        for ty in range(8):
            r=[]
            for tx in range(8):
                byte=tiles[base+ty*4+tx//2]
                r.append((byte>>4) if (tx&1) else (byte&0xF))
            rows.append(r)
        timg.append(rows)
    img=Image.new('RGB',(w*8,h*8),(0,0,0)); px=img.load()
    for li,L in ((3,0),(4,1),(5,2)):
        vals=struct.unpack_from('<%dH'%(w*h), b[li], 0)
        for cy in range(h):
            for cx in range(w):
                v=vals[cy*w+cx]
                if v==0x03FF: continue
                ti=v&0x3FF
                if ti>=tc: continue
                pl=(v>>12)&0xF; hf=(v>>10)&1; vf=(v>>11)&1
                tr=timg[ti]; px0=cx*8; py0=cy*8
                for ty in range(8):
                    sy=7-ty if vf else ty; r=tr[sy]
                    for tx in range(8):
                        nib=r[7-tx if hf else tx]
                        if nib==0 and L>0: continue
                        ci=pl*16+nib
                        if ci*2+1<len(pal):
                            c=pal[ci*2]|(pal[ci*2+1]<<8)
                            px[px0+tx,py0+ty]=((c&0x1F)<<3,((c>>5)&0x1F)<<3,((c>>10)&0x1F)<<3)
    fn='%s/map_%02d.png'%(OUT,i)
    img.save(fn); return fn,w,h
done=[]
for i in range(64):
    r=build(i)
    if r: done.append((i,)+r)
json.dump([{'id':i,'w':w,'h':h,'file':fn} for i,fn,w,h in done], open(OUT+'/index.json','w'))
print('RENDERED', len(done))
# sheet 1
data=[{'id':i,'w':w,'h':h,'file':fn} for i,fn,w,h in done]
COLS=4; CW=520; CH=430
for s in range(4):
    chunk=data[s*16:(s+1)*16]
    if not chunk: break
    rows=(len(chunk)+COLS-1)//COLS
    sheet=Image.new('RGB',(COLS*CW, rows*CH),(20,20,30)); dr=ImageDraw.Draw(sheet)
    for k,it in enumerate(chunk):
        im=Image.open(it['file']); im.thumbnail((CW-12,CH-34))
        x=(k%COLS)*CW+6; y=(k//COLS)*CH+6
        sheet.paste(im,(x,y))
        dr.text((x+4,y+CH-26),'id %d  %dx%d'%(it['id'],it['w'],it['h']),fill=(255,220,120))
    sheet.save(OUT+'/_sheet_%d.png'%(s+1))
print('sheets ok')
