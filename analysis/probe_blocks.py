import importlib.util, sys, json, collections
spec = importlib.util.spec_from_file_location('dc', 'D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
b = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
sel = [x for x in b if 0x08410000 <= x[0] < 0x08420000][:8]
for a,s,f in sel:
    try:
        data, fmt, lad = dc.unpack(rom, a-0x08000000)
        print('0x%08X size 0x%05X fmt %s  head: %s' % (a, len(data), fmt, data[:32].hex()))
    except Exception as e:
        print('0x%08X fail %s' % (a, e))