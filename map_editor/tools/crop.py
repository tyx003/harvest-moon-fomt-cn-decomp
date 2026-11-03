"""Crop a region out of a PNG. usage: python crop.py in.png out.png x y w h"""
import sys

sys.path.insert(0, __file__.rsplit('\\', 1)[0])
from pngdiff import read_png, write_png  # noqa: E402


def main():
    src, dst = sys.argv[1], sys.argv[2]
    x, y, w, h = (int(v) for v in sys.argv[3:7])
    width, height, channels, rows = read_png(src)
    x2 = min(width, x + w)
    y2 = min(height, y + h)
    out = []
    for yy in range(y, y2):
        row = rows[yy]
        line = bytearray()
        for xx in range(x, x2):
            px = row[xx * channels:xx * channels + 3]
            line += px
        out.append(bytes(line))
    write_png(dst, x2 - x, y2 - y, out)
    print('cropped %dx%d' % (x2 - x, y2 - y))


if __name__ == '__main__':
    main()
