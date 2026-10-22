import struct, zlib, sys

def bgr555_to_rgb(v):
    r = (v & 0x1F) << 3
    g = ((v >> 5) & 0x1F) << 3
    b = ((v >> 10) & 0x1F) << 3
    return r | (r >> 5), g | (g >> 5), b | (b >> 5)

def write_png(path, w, h, pix):
    raw = bytearray()
    for row in pix:
        raw.append(0)
        for (r, g, b) in row:
            raw += bytes((r, g, b))
    def chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data) & 0xffffffff)
    png = b'\x89PNG\r\n\x1a\n'
    png += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(bytes(raw), 9))
    png += chunk(b'IEND', b'')
    open(path, 'wb').write(png)

def render_mode3(rom, off, w, h, out):
    pix = []
    for y in range(h):
        row = []
        for x in range(w):
            o = off + (y * w + x) * 2
            v = rom[o] | (rom[o + 1] << 8)
            row.append(bgr555_to_rgb(v))
        pix.append(row)
    write_png(out, w, h, pix)

if __name__ == '__main__':
    rom = open(r'D:\Gba\HMCN.gba', 'rb').read()
    render_mode3(rom, 0x780120, 240, 160, r'D:\Gba\analysis\splash.png')
    print('ok')
