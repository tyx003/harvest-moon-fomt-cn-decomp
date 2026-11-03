import struct
from PIL import Image, ImageDraw
rom = open('D:/Gba/HMCN.gba','rb').read()
LIST_BASE = 0x082B494C
TILE_BASE = 0x082B69B8   # 立绘 0 (里克) 的 tile 数据
PAL_BASE = 0x083111FC

def s8(v): return v-256 if v>=128 else v
def s9(v): return v-512 if v>=256 else v

def decode(e):
    f1,f2,off,_ = e
    dx = s9(f2 & 0x1FF); dy = s8(f1 & 0xFF)
    A = f1 >> 14; B = f2 >> 14
    if A == 0:
        w = h = 8 << B
    else:
        p = ((B+1) >> 1) + 1
        r2 = 8 << p
        r0 = 8 if B == 1 else (r2 >> 1)
        if A == 1: h, w = r0, r2
        else:      h, w = r2, r0
    return dx, dy, w, h, off

def read_list(a):
    o = a - 0x08000000; out = []
    while len(out) < 32:
        e = struct.unpack_from('<4H', rom, o + len(out)*8)
        if e[3] != 0: break
        out.append(e)
        nxt = struct.unpack_from('<4H', rom, o + len(out)*8)
        if nxt[2] == 0: break
    return out

lists = []
a = LIST_BASE
while a < 0x082C0000:
    e = read_list(a)
    if not e: break
    lists.append((a, e))
    a += len(e)*8
print('精灵表数:', len(lists))

def pal(n):
    o = PAL_BASE + n*0x20 - 0x08000000
    vals = [struct.unpack_from('<H', rom, o+i*2)[0] for i in range(16)]
    def rgb(c):
        r=c&0x1F; g=(c>>5)&0x1F; b=(c>>10)&0x1F
        return ((r<<3)|(r>>2),(g<<3)|(g>>2),(b<<3)|(b>>2))
    return {i: rgb(vals[i]) for i in range(16)}

# 遍历: 依次累加每个立绘的 tile 数
addr = TILE_BASE
index = {}
for i,(la,entries) in enumerate(lists):
    dec = [decode(e) for e in entries]
    ntiles = max(o + (w//8)*(h//8) for dx,dy,w,h,o in dec)
    index[i] = (addr, dec, ntiles)
    addr += ntiles*32
print('累计到托马斯附近检查: 总 tile', (addr-TILE_BASE)//32)

def render(i, palno, scale=3):
    a, dec, nt = index[i]
    P = pal(palno)
    xs=[d[0] for d in dec]; ys=[d[1] for d in dec]
    x0=min(xs); y0=min(ys)
    W=max(d[0]+d[2] for d in dec)-x0; H=max(d[1]+d[3] for d in dec)-y0
    img=Image.new('RGB',(W,H),(0,255,0)); px=img.load()
    for (dx,dy,w,h,ofs) in dec:
        tw,th=w//8,h//8
        for t in range(tw*th):
            tx,ty=t%tw,t//tw; o=a+(ofs+t)*32-0x08000000
            for y in range(8):
                for x in range(8):
                    b=rom[o+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                    if v==0: continue
                    X=dx-x0+tx*8+x; Y=dy-y0+ty*8+y
                    if 0<=X<W and 0<=Y<H: px[X,Y]=P[v]
    return img

known = [('Rick',0,0), ('Elli',97,36), ('Yu',103,38)]
for name,i,p in known:
    im = render(i,p)
    im.resize((im.width*3,im.height*3), Image.NEAREST).save('D:/Gba/analysis/out/auto_%s.png' % name)
    print('%s list#%d -> 0x%08X  %d tiles  %s' % (name,i,index[i][0],index[i][2],im.size))