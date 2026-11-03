import struct, sys
d = open('HMCN.gba','rb').read()

def lz77(data, off, limit=None):
    if data[off] != 0x10: return None
    size = data[off+1] | (data[off+2]<<8) | (data[off+3]<<16)
    if size == 0 or size > 0x200000: return None
    out = bytearray(); p = off+4
    while len(out) < size:
        if p >= len(data): return None
        flags = data[p]; p += 1
        for bit in range(8):
            if len(out) >= size: break
            if flags & (0x80 >> bit):
                if p+1 >= len(data): return None
                out += data[p:p+2]; p += 2
            else:
                if p+1 >= len(data): return None
                b0, b1 = data[p], data[p+1]; p += 2
                length = (b0 >> 4) + 3
                disp = (((b0 & 0xF) << 8) | b1) + 1
                if disp > len(out): return None
                for _ in range(length):
                    out.append(out[len(out)-disp])
    return (size, p - off)

def rle(data, off):
    if data[off] != 0x30: return None
    size = data[off+1] | (data[off+2]<<8) | (data[off+3]<<16)
    if size == 0 or size > 0x200000: return None
    out = bytearray(); p = off+4
    while len(out) < size:
        if p >= len(data): return None
        ctrl = data[p]; p += 1
        if ctrl & 0x80:
            n = (ctrl & 0x7F) + 3
            if p >= len(data): return None
            out += bytes([data[p]]) * n; p += 1
        else:
            n = (ctrl & 0x7F) + 1
            if p+n > len(data): return None
            out += data[p:p+n]; p += n
    return (size, p - off)

lz = []; r = []
for i in range(0, len(d)-8, 4):
    b = d[i]
    if b == 0x10:
        res = lz77(d, i)
        if res: lz.append((0x08000000+i, res[0], res[1]))
    elif b == 0x30:
        res = rle(d, i)
        if res: r.append((0x08000000+i, res[0], res[1]))
print('验证通过的 LZ77 块:', len(lz))
print('验证通过的 RLE 块:', len(r))
for a,s,c in lz[:8]: print('  LZ 0x%08X -> 0x%X 字节 (压缩 0x%X)' % (a,s,c))
for a,s,c in r[:6]: print('  RLE 0x%08X -> 0x%X 字节 (压缩 0x%X)' % (a,s,c))