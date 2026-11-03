import struct, json, importlib.util, sys
spec = importlib.util.spec_from_file_location('dc','D:/Gba/analysis/popuri.py'); dc = importlib.util.module_from_spec(spec); sys.modules['dc']=dc; spec.loader.exec_module(dc)
rom = open('D:/Gba/HMCN.gba','rb').read()
blocks = json.load(open('D:/Gba/analysis/out/popuri_blocks.json'))
decomp = bytearray()
for a,s,f in blocks:
    try: decomp.extend(dc.unpack(rom, a-0x08000000)[0])
    except Exception: pass
decomp = bytes(decomp)
# (x, y, w, h) 绝对坐标
rick=[(16,72,32,32),(48,72,16,32),(16,40,32,32),(48,40,16,32),(16,32,32,8),(48,32,16,8)]
th=[(8,72,32,32),(40,72,32,32),(24,24,32,16),(16,40,32,32),(48,40,16,32)]
def code(w,h):
    m={(8,8):(0,0),(16,16):(0,1),(32,32):(0,2),(64,64):(0,3),(16,8):(1,0),(32,8):(1,1),(32,16):(1,2),(64,32):(1,3),(8,16):(2,0),(8,32):(2,1),(16,32):(2,2),(32,64):(2,3)}
    s,z=m[(w,h)]; return s*4+z
def encs(entries, tag):
    out=[]
    # 1) x|y<<8|code<<16  (u32)
    out.append((tag+' u32 x|y<<8|code<<16', b''.join(struct.pack('<I', x|(y<<8)|(code(w,h)<<16)) for x,y,w,h in entries)))
    # 2) (x/8)|((y/8)<<8)|code<<16
    out.append((tag+' u32 x8|y8<<8|code<<16', b''.join(struct.pack('<I', (x//8)|((y//8)<<8)|(code(w,h)<<16)) for x,y,w,h in entries)))
    # 3) u16 x|y<<8, u16 code|tileoffset<<8
    out.append((tag+' u16 x|y<<8 + code', b''.join(struct.pack('<HH', x|(y<<8), code(w,h)) for x,y,w,h in entries)))
    # 4) 4 bytes x,y,w,h
    out.append((tag+' bytes x,y,w,h', b''.join(bytes([x,y,w,h]) for x,y,w,h in entries)))
    return out
for tag,entries in (('rick',rick),('thomas',th)):
    for name,pat in encs(entries,tag):
        a = rom.find(pat); b = decomp.find(pat)
        print('%-40s ROM %s  decomp %s' % (name, hex(0x08000000+a) if a>=0 else '-', hex(b) if b>=0 else '-'))
print('done')