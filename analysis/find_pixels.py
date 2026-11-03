import importlib.util, sys, json, struct
from PIL import Image, ImageDraw
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
d = rom
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
bset = {a:s for a,s,f in blocks}
used=set()
base=0x105A24
for n in range(62):
    o=base+n*0x28
    for k in range(8):
        x=struct.unpack_from('<I',d,o+k*4)[0]
        if x in bset: used.add(x)
rest=[(a,s) for a,s in bset.items() if a not in used and s % 32 == 0 and s <= 0x2000]
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
pals=[a for a,s,f in blocks if s==0x1E0]
pal=dec(pals[0])
def bgr(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
def index_like(data):
    n=len(data)//2; c=0
    for i in range(0, len(data)-1, 2):
        v=data[i]|(data[i+1]<<8)
        if v < 0x0400: c+=1
    return c/max(n,1)
cand=[]
for a,s in rest:
    data=dec(a)
    sc=index_like(data)
    cand.append((a,s,sc,data))
cand.sort(key=lambda x: x[2])
print('候选像素块(非索引):')
for a,s,sc,_ in cand[:12]: print('  0x%08X size 0x%05X index 比例 %.2f' % (a,s,sc))
def render(data, w, path, scale=2, bank=0):
    n=len(data)//32; h=(n+w-1)//w
    img=Image.new('RGB',(w*8,h*8),(24,24,24)); px=img.load()
    for t in range(n):
        tx,ty=t%w,t//w
        for y in range(8):
            for x in range(8):
                b=data[t*32+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v==0: continue
                idx=bank*16+v
                if idx*2+1<len(pal):
                    c=pal[idx*2]|(pal[idx*2+1]<<8)
                    px[tx*8+x,ty*8+y]=bgr(c)
    img=img.resize((img.width*scale,img.height*scale),Image.NEAREST)
    img.save(path); return img.size
for a,s,sc,data in cand[:6]:
    print(render(data, 8, 'D:/Gba/analysis/out/px_%08X.png' % a), hex(a))