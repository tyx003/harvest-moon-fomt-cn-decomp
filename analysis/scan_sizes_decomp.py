import struct, json, importlib.util, sys
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py'); dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
targets_u16 = {7280:'7280t', 7401:'7401t', 7850:'7850t'}
targets_u32 = {0x38D20:'0x38D20', 0x39D20:'0x39D20', 0x3D540:'0x3D540'}
for a,s,f in blocks:
    try: data = dc.unpack(rom, a-0x08000000)[0]
    except Exception: continue
    for i in range(0, len(data)-4, 2):
        v16 = struct.unpack_from('<H', data, i)[0]
        if v16 in targets_u16:
            print('0x%08X +0x%X u16 %s' % (a, i, targets_u16[v16]))
        v32 = struct.unpack_from('<I', data, i)[0]
        if v32 in targets_u32:
            print('0x%08X +0x%X u32 %s' % (a, i, targets_u32[v32]))
print('done')