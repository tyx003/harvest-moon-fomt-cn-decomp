"""把一段字节范围里的所有 2 字节码渲染成一张图（0x00 当分隔/空格）。"""
import struct
import sys
import zlib

ROM = r'D:\Gba\archive\HMCN.gba'
BASE, PITCH = 0x752E7C, 24
TBL = 0x77B76C
rom = open(ROM, 'rb').read()


def u16(o):
    return int.from_bytes(rom[o:o + 2], 'little')


def c2i(hi, lo):
    if 0x81 <= hi <= 0x9F:
        k = (hi - 0x81) * 189 + (lo - 0x40)
    elif 0xE0 <= hi <= 0xEA:
        k = (hi - 0xC1) * 189 + (lo - 0x40)
    else:
        return None
    if not (0 <= k < 7850):
        return None
    v = u16(TBL + k * 2)
    return 0xFFFFFFFF if v == 0xFFFF else v


def write_png(path, w, h, pix):
    raw = bytearray()
    for row in pix:
        raw.append(0)
        for v in row:
            raw += bytes((v, v, v))

    def chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data) & 0xffffffff)
    png = b'\x89PNG\r\n\x1a\n'
    png += chunk(b'IHDR', struct.pack('>IIBBBBB', w, h, 8, 2, 0, 0, 0))
    png += chunk(b'IDAT', zlib.compress(bytes(raw), 9))
    png += chunk(b'IEND', b'')
    open(path, 'wb').write(png)


def main():
    start = int(sys.argv[1], 16)
    end = int(sys.argv[2], 16)
    out = sys.argv[3] if len(sys.argv) > 3 else 'atlas.png'

    idxs = []
    i = start
    while i < end - 1:
        b = rom[i]
        if b == 0x00:
            idxs.append(None)
            i += 1
            continue
        if b == 0x0D or b == 0x0A:
            idxs.append(None)
            i += 1
            continue
        if b == 0x05:
            i += 2
            continue
        if 0x81 <= b <= 0x9F or 0xE0 <= b <= 0xEA:
            idxs.append(c2i(b, rom[i + 1]))
            i += 2
        else:
            idxs.append(None)
            i += 1

    scale, cols = 2, 24
    cw, ch = 16 * scale, 12 * scale
    rows = (len(idxs) + cols - 1) // cols
    W, H = cols * cw, rows * ch
    pix = [[255] * W for _ in range(H)]
    for k, g in enumerate(idxs):
        if g is None or g == 0xFFFFFFFF or g > 6900:
            continue
        cx, cy = (k % cols) * cw, (k // cols) * ch
        a = BASE + g * PITCH
        for y in range(12):
            v = (rom[a + y * 2] << 8) | rom[a + y * 2 + 1]
            for x in range(16):
                if (v >> (15 - x)) & 1:
                    for dy in range(scale):
                        for dx in range(scale):
                            pix[cy + y * scale + dy][cx + x * scale + dx] = 0
    write_png(out, W, H, pix)
    print('0x%X..0x%X  %d 个字形 -> %s (%dx%d)' % (start, end, len(idxs), out, W, H))


if __name__ == '__main__':
    main()
