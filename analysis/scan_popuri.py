import importlib.util, sys, struct, collections, time
spec = importlib.util.spec_from_file_location('dc', 'D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc'] = dc; spec.loader.exec_module(dc)

_orig = dc.ReadBits.read_bits
class Guard(Exception): pass
state = {'n': 0}
def guarded(self, num_bits):
    state['n'] += 1
    if state['n'] > 2_000_000: raise Guard()
    return _orig(self, num_bits)
dc.ReadBits.read_bits = guarded

rom = open('D:/Gba/HMCN.gba','rb').read()
cands = []
for i in range(0, len(rom)-4, 4):
    if rom[i] != 0x70: continue
    head = int.from_bytes(rom[i:i+4], 'little')
    size = head >> 8
    if 0x20 <= size <= 0x40000: cands.append((i, size))
print('候选头:', len(cands), flush=True)
ok = []
t0 = time.time()
for k, (off, size) in enumerate(cands):
    state['n'] = 0
    try:
        data, fmt, lad = dc.unpack(rom, off)
        if len(data) == size: ok.append((off, size, fmt))
    except Exception:
        pass
    if k % 2000 == 0: print('  ...%d/%d ok=%d %.1fs' % (k, len(cands), len(ok), time.time()-t0), flush=True)
print('成功解压:', len(ok))
print('格式分布:', collections.Counter(f for _,_,f in ok).most_common(10))
print('大小分布:');
for s,c in collections.Counter(s for _,s,_ in ok).most_common(20): print('   0x%05X x%d' % (s,c))
import json
json.dump([(0x08000000+o, s, f) for o,s,f in ok], open('D:/Gba/analysis/out/popuri_blocks.json','w'))