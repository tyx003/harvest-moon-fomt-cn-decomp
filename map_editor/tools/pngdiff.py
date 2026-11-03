"""Minimal PNG reader + pixel diff (no PIL needed).

usage: python pngdiff.py a.png b.png [out.png]
"""
import struct
import sys
import zlib


def read_png(path):
    data = open(path, 'rb').read()
    assert data[:8] == b'\x89PNG\r\n\x1a\n', 'not a png'
    pos = 8
    width = height = depth = colour = None
    idat = b''
    while pos < len(data):
        length = struct.unpack_from('>I', data, pos)[0]
        ctype = data[pos + 4:pos + 8]
        payload = data[pos + 8:pos + 8 + length]
        pos += 12 + length
        if ctype == b'IHDR':
            width, height, depth, colour = struct.unpack_from('>IIBB', payload, 0)
            interlace = payload[12]
            assert depth == 8 and interlace == 0, 'unsupported png'
        elif ctype == b'IDAT':
            idat += payload
        elif ctype == b'IEND':
            break
    channels = {0: 1, 2: 3, 4: 2, 6: 4}[colour]
    raw = zlib.decompress(idat)
    stride = width * channels
    rows = []
    prev = bytearray(stride)
    p = 0
    for _ in range(height):
        ftype = raw[p]
        p += 1
        line = bytearray(raw[p:p + stride])
        p += stride
        if ftype == 1:
            for i in range(channels, stride):
                line[i] = (line[i] + line[i - channels]) & 0xFF
        elif ftype == 2:
            for i in range(stride):
                line[i] = (line[i] + prev[i]) & 0xFF
        elif ftype == 3:
            for i in range(stride):
                left = line[i - channels] if i >= channels else 0
                line[i] = (line[i] + ((left + prev[i]) >> 1)) & 0xFF
        elif ftype == 4:
            for i in range(stride):
                a = line[i - channels] if i >= channels else 0
                b = prev[i]
                c = prev[i - channels] if i >= channels else 0
                pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
                pred = a if (pa <= pb and pa <= pc) else (b if pb <= pc else c)
                line[i] = (line[i] + pred) & 0xFF
        rows.append(bytes(line))
        prev = line
    return width, height, channels, rows


def write_png(path, width, height, rows):
    raw = b''.join(b'\x00' + row for row in rows)

    def chunk(name, payload):
        body = name + payload
        return struct.pack('>I', len(payload)) + body + struct.pack('>I', zlib.crc32(body) & 0xFFFFFFFF)

    out = b'\x89PNG\r\n\x1a\n'
    out += chunk(b'IHDR', struct.pack('>IIBBBBB', width, height, 8, 2, 0, 0, 0))
    out += chunk(b'IDAT', zlib.compress(raw, 6))
    out += chunk(b'IEND', b'')
    open(path, 'wb').write(out)


def main():
    a_path, b_path = sys.argv[1], sys.argv[2]
    wa, ha, ca, ra = read_png(a_path)
    wb, hb, cb, rb = read_png(b_path)
    print('a: %dx%d ch=%d   b: %dx%d ch=%d' % (wa, ha, ca, wb, hb, cb))
    if (wa, ha) != (wb, hb):
        print('size mismatch')
        return
    diff = 0
    buckets = {}
    out_rows = []
    for y in range(ha):
        row_a = ra[y]
        row_b = rb[y]
        out = bytearray(wa * 3)
        for x in range(wa):
            pa = row_a[x * ca:x * ca + 3]
            pb = row_b[x * cb:x * cb + 3]
            if pa != pb:
                diff += 1
                buckets[bytes(pb)] = buckets.get(bytes(pb), 0) + 1
                out[x * 3:x * 3 + 3] = b'\xff\x00\xff'
            else:
                out[x * 3:x * 3 + 3] = pa
        out_rows.append(bytes(out))
    total = wa * ha
    print('different pixels: %d / %d (%.2f%%)' % (diff, total, 100.0 * diff / total))
    top = sorted(buckets.items(), key=lambda kv: -kv[1])[:8]
    for colour, count in top:
        print('   ref colour #%02x%02x%02x x%d' % (colour[0], colour[1], colour[2], count))
    if len(sys.argv) > 3:
        write_png(sys.argv[3], wa, ha, out_rows)
        print('wrote', sys.argv[3])


if __name__ == '__main__':
    main()
