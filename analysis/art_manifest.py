import importlib.util, sys, json, collections
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py')
dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
cat = collections.Counter(); total = collections.Counter()
rows = []
tmap_sizes = {0x800:'tilemap 32x32', 0x4B0:'tilemap 30x20', 0x1800:'tilemap 48x32/64x24', 0x1000:'tilemap 32x32(64B/entry?)'}
for a, s, f in blocks:
    if s == 0x8000: k = 'tileset 256x256 (1024 tiles)'
    elif s == 0x1E0: k = 'palette 240 colours'
    elif s == 0x690: k = 'palette group (840 u16)'
    elif s in tmap_sizes: k = tmap_sizes[s]
    elif s % 0x800 == 0: k = 'tilemap/索引块 0x%X' % s
    elif s % 32 == 0: k = 'tiles/图像 0x%X' % s
    else: k = '其它 0x%X' % s
    cat[k] += 1; total[k] += s; rows.append((a,s,f,k))
print('分类统计:')
for k in sorted(cat, key=lambda x:-total[x]):
    print('  %-32s %3d 块  %8d 字节' % (k, cat[k], total[k]))
json.dump(rows, open('D:/Gba/analysis/out/art_manifest.json','w'))
print('总块数', len(rows), '解压后总计', sum(total.values()), '字节')