import importlib.util, sys, json, struct
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py'); dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
known = set(a for a,s,f in json.load(open('D:/Gba/analysis/out/popuri_blocks.json')))
state={'n':0}
orig = dc.ReadBits.read_bits
class Guard(Exception): pass
def guarded(self, nb):
    state['n'] += 1
    if state['n'] > 1000000: raise Guard()
    return orig(self, nb)
dc.ReadBits.read_bits = guarded
extra = []
for off in range(0x0F0000, 0x4E0CE0):
    if rom[off] != 0x70: continue
    size = (rom[off+1] | (rom[off+2]<<8) | (rom[off+3]<<16)) if off+3 < len(rom) else 0
    if not (0x100 <= size <= 0x40000): continue
    if 0x08000000+off in known: continue
    state['n'] = 0
    try:
        data, fmt, lad = dc.unpack(rom, off)
        if len(data) == size: extra.append((0x08000000+off, size, fmt))
    except Exception:
        pass
print('新增非对齐解压块:', len(extra))
for a,s,f in extra[:20]: print('  0x%08X 0x%05X fmt %s' % (a,s,f))
json.dump(extra, open('D:/Gba/analysis/out/popuri_extra.json','w'))