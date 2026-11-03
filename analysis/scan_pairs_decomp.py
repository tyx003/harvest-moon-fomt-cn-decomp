import struct, json, importlib.util, sys
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py'); dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
for a,s,f in blocks:
    try: data = dc.unpack(rom, a-0x08000000)[0]
    except Exception: continue
    for w,fmt,nm in ((2,'<H','u16'),(4,'<I','u32')):
        for i in range(0, len(data)-2*w, w):
            v1 = struct.unpack_from(fmt, data, i)[0]
            v2 = struct.unpack_from(fmt, data, i+w)[0]
            if (v1,v2) in ((78,35),(80,36),(35,78),(36,80)):
                print('0x%08X +0x%X  %s: %d,%d' % (a, i, nm, v1, v2))
print('done')