import importlib.util, sys, json, struct
from PIL import Image, ImageDraw
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read(); d=rom
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
bset = {a:s for a,s,f in blocks}
used=set()
for n in range(62):
    o=0x105A24+n*0x28
    for k in range(8): used.add(struct.unpack_from('<I',d,o+k*4)[0])
rest=[(a,s) for a,s in bset.items() if a not in used and s % 32 == 0]
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
pals=[a for a,s,f in blocks if s==0x1E0]
pal=dec(pals[0])
def bgr(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
def index_like(data):
    n=max(len(data)//2,1); c=0
    for i in range(0,len(data)-1,2):
        if (data[i]|(data[i+1]<<8)) < 0x0400: c+=1
    return c/n
cand=[]
for a,s in rest:
    data=dec(a)
    if index_like(data) < 0.45: cand.append((a,s,data))
cand.sort()
print('像素类未引用块:', len(cand))
CELL=128; LBL=12; COLS=4
def tile16(data):
    n=len(data)//32; w=16; h=(n+w-1)//w
    img=Image.new('RGB',(w*8,h*8),(24,24,24)); px=img.load()
    for t in range(n):
        tx,ty=t%w,t//w
        for y in range(8):
            for x in range(8):
                b=data[t*32+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v==0: continue
                idx=v
                c=pal[idx*2]|(pal[idx*2+1]<<8)
                px[tx*8+x,ty*8+y]=bgr(c)
    ww,hh=img.size
    sc=min(CELL/ww, CELL/hh)
    return img.resize((max(1,int(ww*sc)), max(1,int(hh*sc))), Image.NEAREST)
per=12
for si in range(0, min(len(cand),36), per):
    group=cand[si:si+per]
    rows=(len(group)+COLS-1)//COLS
    sheet=Image.new('RGB',(COLS*CELL, rows*(CELL+LBL)),(0,0,0)); dr=ImageDraw.Draw(sheet)
    for i,(a,s,data) in enumerate(group):
        im=tile16(data)
        x=(i%COLS)*CELL; y=(i//COLS)*(CELL+LBL)
        sheet.paste(im,(x+(CELL-im.width)//2, y+LBL+(CELL-im.height)//2))
        dr.text((x+2,y), '0x%08X' % a, fill=(255,255,0))
    p='D:/Gba/analysis/out/pxsheet_%d.png' % (si//per+1)
    sheet.save(p); print(p, sheet.size)