import json
d = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
inblock = [a-0x08000000 for a,s,f in blocks]
def stats(off, w=64, h=64):
    win = d[off:off+2048]
    distinct = len(set(win))
    nz = sum(1 for b in win if b) / 2048
    tot=0; cnt=0
    for y in range(h):
        for x in range(w-1):
            b0 = d[off + y*(w//2) + x//2]; b1 = d[off + y*(w//2) + (x+1)//2]
            v0 = (b0>>4) if x&1 else (b0&0xF); v1 = (b1>>4) if (x+1)&1 else (b1&0xF)
            tot += 1 if abs(v0-v1)<=1 else 0; cnt+=1
    return distinct, nz, tot/cnt
res=[]
for off in range(0x0F0000, 0x7B0000-2048, 1024):
    if any(abs(off-b)<2048 for b in inblock): continue
    dist, nz, sm = stats(off)
    if dist < 24 or nz < 0.15 or nz > 0.98: continue
    res.append((sm, dist, nz, off))
res.sort(reverse=True)
print('候选(排除空白/单色):')
for sm,dist,nz,off in res[:15]: print('  0x%06X smooth %.2f distinct %d nz %.2f' % (off,sm,dist,nz))