import struct, json, importlib.util, sys
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py'); dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
rick=[(0,0),(32,0),(0,8),(32,8),(0,40),(32,40)]
th=[(0,48),(32,48),(16,0),(8,16),(40,16)]
pats = {
 'rick xy bytes': bytes([c for p in rick for c in p]),
 'rick xy u16': b''.join(struct.pack('<2H',*p) for p in rick),
 'thomas xy bytes': bytes([c for p in th for c in p]),
 'thomas xy u16': b''.join(struct.pack('<2H',*p) for p in th),
}
for a,s,f in blocks:
    try: data = dc.unpack(rom, a-0x08000000)[0]
    except Exception: continue
    for name,pat in pats.items():
        i = data.find(pat)
        if i>=0: print('0x%08X +0x%X  %s' % (a,i,name))
print('done')