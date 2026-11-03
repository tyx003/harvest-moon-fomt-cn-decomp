import importlib.util, sys, json
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))

def nib(data, w, idx):
    x = idx % w; y = idx // w
    b = data[(y*(w//2)) + (x//2)]
    return (b >> 4) if (x & 1) else (b & 0xF)

def smooth(data, w):
    n = len(data)*2
    h = n // w
    if h == 0: return 0.0, 0
    tot = 0; cnt = 0
    for y in range(h):
        for x in range(w-1):
            a = nib(data, w, y*w+x); b = nib(data, w, y*w+x+1)
            tot += 1 if abs(a-b) <= 1 else 0; cnt += 1
    for y in range(h-1):
        for x in range(w):
            a = nib(data, w, y*w+x); b = nib(data, w, (y+1)*w+x)
            tot += 1 if abs(a-b) <= 1 else 0; cnt += 1
    return (tot/cnt if cnt else 0), h

rows = []
for a, s, f in blocks:
    if s > 0x10000: continue
    try: data, fmt, lad = dc.unpack(rom, a-0x08000000)
    except Exception: continue
    best = (0, 0)
    for w in (16,24,32,40,48,56,64,80,96,120,128,160,240):
        if (len(data)*2) % w: continue
        sc, h = smooth(data, w)
        if sc > best[0]: best = (sc, w)
    rows.append((best[0], best[1], a, s))
rows.sort(reverse=True)
print('平滑度排名（可能是图片/立绘）:')
for sc, w, a, s in rows[:15]:
    print('  smooth %.2f  w=%3d  0x%08X  size 0x%05X' % (sc, w, a, s))
json.dump([(a,s,round(sc,3),w) for sc,w,a,s in rows], open('D:/Gba/analysis/out/block_scores.json','w'))