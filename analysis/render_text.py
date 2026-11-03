"""把 ROM 里一段文本渲染成 PNG（按 2 字节码 → 字模索引 → 位图）。

用法: python render_text.py <hex_offset> [char_count] [out.png]
"""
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
    return None if v == 0xFFFF else v


def glyph(idx):
    a = BASE + idx * PITCH
    rows = []
    for r in range(12):
        v = (rom[a + r * 2] << 8) | rom[a + r * 2 + 1]
        rows.append([(v >> (15 - c)) & 1 for c in range(16)])
    return rows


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
    off = int(sys.argv[1], 16)
    n = int(sys.argv[2]) if len(sys.argv) > 2 else 120
    out = sys.argv[3] if len(sys.argv) > 3 else 'render_out.png'

    idxs = []
    i = off
    while len(idxs) < n:
        b = rom[i]
        if b == 0:
            break
        if b in (0x0D, 0x0A) or b == 0x05:
            if b == 0x05:
                b2 = rom[i + 1]
                if b2 == 0x00:
                    break
                i += 2
                continue
            idxs.append(None)      # 换行
            i += 1
            continue
        if 0x81 <= b <= 0x9F or 0xE0 <= b <= 0xEA:
            v = c2i(b, rom[i + 1])
            idxs.append(v)
            i += 2
        else:
            if 32 <= b < 127:
                idxs.append(-b)    # ASCII 标记
            i += 1

    scale = 2
    cw, chh = 16 * scale, 12 * scale
    cols = 24
    rows = (len(idxs) + cols - 1) // cols
    W, H = cols * cw, rows * chh
    pix = [[255] * W for _ in range(H)]

    for k, g in enumerate(idxs):
        if g is None or g < 0:
            continue
        cx, cy = (k % cols) * cw, (k // cols) * chh
        rows_bits = glyph(g)
        for y in range(12):
            for x in range(16):
                if rows_bits[y][x]:
                    for dy in range(scale):
                        for dx in range(scale):
                            pix[cy + y * scale + dy][cx + x * scale + dx] = 0
    write_png(out, W, H, pix)

    # 同时输出「可读的码序列」，便于核对
    print('offset 0x%X, %d 个字符 -> %s' % (off, len(idxs), out))
    print('glyph indices:', ' '.join(str(g) for g in idxs[:40]))


if __name__ == '__main__':
    main()
