vram = open('D:/Gba/mGBA-0.10.3-win64/0x6000000','rb').read()
rom = open('D:/Gba/HMCN.gba','rb').read()
tiles = vram[0x10000+0x180*32 : 0x10000+0x1C0*32]
print('portrait tiles bytes:', len(tiles))
def find(pat, data):
    out=[]; i=0
    while True:
        i = data.find(pat, i)
        if i<0: break
        out.append(i); i+=1
    return out
hits=[]
for t in range(64):
    chunk = tiles[t*32:(t+1)*32]
    if chunk == b'\x00'*32: continue
    h = find(chunk, rom)
    if h: hits.append((t,[hex(0x08000000+x) for x in h[:4]]))
print('在 ROM 里找到的 tile 数:', len(hits))
for t,h in hits[:20]: print('  tile %2d -> %s' % (t,h))
# 也试 16 字节 tile（2bpp/1bpp 可能性）
print()
print('tile 0..3 原始字节:', tiles[:64].hex())