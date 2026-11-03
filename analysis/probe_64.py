import importlib.util, sys, json
from PIL import Image
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json')); blocks.sort()
def dec(a): return dc.unpack(rom, a-0x08000000)[0]
def bgr(c): return ((c&0x1F)<<3, ((c>>5)&0x1F)<<3, ((c>>10)&0x1F)<<3)
pals = [a for a,s,f in blocks if s==0x1E0]
blk800 = [(a,s) for a,s,f in blocks if s==0x800]
print('0x800 块:', [hex(a) for a,_ in blk800])
pald = dec(pals[0])
def render(data, bank, w, h, path, scale=4):
    img=Image.new('RGB',(w*8,h*8),(24,24,24)); px=img.load()
    for t in range(w*h):
        tx,ty=t%w,t//w
        for y in range(8):
            for x in range(8):
                b=data[t*32+y*4+x//2]; v=(b>>4) if x&1 else (b&0xF)
                if v==0: continue
                idx=bank*16+v
                if idx*2+1<len(pald):
                    c=pald[idx*2]|(pald[idx*2+1]<<8); px[tx*8+x,ty*8+y]=bgr(c)
    img=img.resize((img.width*scale,img.height*scale),Image.NEAREST)
    img.save(path); return img.size
def score(data, bank):
    n=0
    for t in range(len(data)//32):
        for i in range(32):
            b=data[t*32+i]
            for v in (b&0xF,b>>4):
                if v: n+=1
    return n
for a,_ in blk800[:6]:
    d = dec(a)
    best = max(range(15), key=lambda b: score(d,b))
    print('0x%08X  bank=%d' % (a,best))
    render(d, best, 8, 8, 'D:/Gba/analysis/out/obj64_%08X.png' % a)