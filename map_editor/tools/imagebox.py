"""Locate the map image inside a screenshot: prints "<x> <y> <w> <h>".

usage: python imagebox.py shot.png [x0 x1 y0 y1]   (canvas bounds, optional)
"""
import sys

sys.path.insert(0, __file__.rsplit('\\', 1)[0])
from pngdiff import read_png  # noqa: E402

BACKGROUND = (24, 25, 28)


def is_content(pixel):
    return abs(pixel[0] - BACKGROUND[0]) + abs(pixel[1] - BACKGROUND[1]) + abs(
        pixel[2] - BACKGROUND[2]) > 12


def main():
    width, height, channels, rows = read_png(sys.argv[1])
    x0, x1, y0, y1 = 300, width - 8, 55, height - 95
    if len(sys.argv) >= 6:
        x0, x1, y0, y1 = (int(v) for v in sys.argv[2:6])

    def px(x, y):
        i = x * channels
        return rows[y][i], rows[y][i + 1], rows[y][i + 2]

    mid_y = (y0 + y1) // 2
    left = right = None
    for x in range(x0, x1):
        if is_content(px(x, mid_y)):
            left = x
            break
    for x in range(x1 - 1, x0 - 1, -1):
        if is_content(px(x, mid_y)):
            right = x
            break
    if left is None or right is None:
        print('0 0 0 0')
        return
    mid_x = (left + right) // 2
    top = bottom = None
    for y in range(y0, y1):
        if is_content(px(mid_x, y)):
            top = y
            break
    for y in range(y1 - 1, y0 - 1, -1):
        if is_content(px(mid_x, y)):
            bottom = y
            break
    if top is None or bottom is None:
        print('0 0 0 0')
        return
    print('%d %d %d %d' % (left, top, right - left + 1, bottom - top + 1))


if __name__ == '__main__':
    main()
