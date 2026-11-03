"""Stage-5 acceptance check: sprite banks, frames and animations on the CN ROM.

usage: python check_sprites.py <map_editor_cli.exe> <rom>

Also compares a few renders against verify/sprites_ref/*.png so the OAM flip fix
(the whole OBJ is mirrored, not just each tile) cannot regress.
"""
import os
import re
import subprocess
import sys

# bank name -> (anims, frames, oam, tiles, palettes)
BANK_COUNTS = {
    '立绘': (184, 184, 1037, 11586, 52),
    '物品': (493, 500, 101, 1624, 342),
    '角色': (2551, 3009, 4795, 24398, 162),
}
ASCII_LABELS = {'立绘': 'portraits', '物品': 'items', '角色': 'characters'}

FAILURES = []
HERE = os.path.dirname(os.path.abspath(__file__))
REF = os.path.join(os.path.dirname(HERE), 'verify', 'sprites_ref')


def run(cli, *args):
    result = subprocess.run([cli] + list(args), capture_output=True, text=True, encoding='utf-8',
                            errors='replace')
    return result.stdout + result.stderr


def check(label, ok, detail=''):
    if ok:
        print('ok   %s' % label)
    else:
        FAILURES.append(label)
        print('FAIL %s   %s' % (label, detail))


def read_png(path):
    """Minimal RGBA PNG reader."""
    import struct
    import zlib
    data = open(path, 'rb').read()
    assert data[:8] == b'\x89PNG\r\n\x1a\n'
    pos = 8
    width = height = 0
    idat = b''
    while pos < len(data):
        length = struct.unpack('>I', data[pos:pos + 4])[0]
        kind = data[pos + 4:pos + 8]
        payload = data[pos + 8:pos + 8 + length]
        if kind == b'IHDR':
            width, height = struct.unpack('>II', payload[:8])
        elif kind == b'IDAT':
            idat += payload
        elif kind == b'IEND':
            break
        pos += 12 + length
    raw = zlib.decompress(idat)
    stride = width * 4
    pixels = bytearray(width * height * 4)
    previous = bytearray(stride)
    for y in range(height):
        offset = y * (stride + 1)
        kind = raw[offset]
        line = bytearray(raw[offset + 1:offset + 1 + stride])
        if kind == 1:
            for i in range(4, stride):
                line[i] = (line[i] + line[i - 4]) & 0xFF
        elif kind == 2:
            for i in range(stride):
                line[i] = (line[i] + previous[i]) & 0xFF
        elif kind == 3:
            for i in range(stride):
                left = line[i - 4] if i >= 4 else 0
                line[i] = (line[i] + ((left + previous[i]) >> 1)) & 0xFF
        elif kind == 4:
            for i in range(stride):
                left = line[i - 4] if i >= 4 else 0
                up = previous[i]
                upleft = previous[i - 4] if i >= 4 else 0
                estimate = left + up - upleft
                pa, pb, pc = abs(estimate - left), abs(estimate - up), abs(estimate - upleft)
                predictor = left if (pa <= pb and pa <= pc) else (up if pb <= pc else upleft)
                line[i] = (line[i] + predictor) & 0xFF
        pixels[y * stride:(y + 1) * stride] = line
        previous = line
    return width, height, pixels


def compare_with_reference(label, rendered, reference):
    if not os.path.exists(reference):
        check(label, False, 'missing reference %s' % reference)
        return
    w1, h1, first = read_png(rendered)
    w2, h2, second = read_png(reference)
    if (w1, h1) != (w2, h2):
        check(label, False, 'size %dx%d vs %dx%d' % (w1, h1, w2, h2))
        return
    different = sum(1 for i in range(0, len(first), 4) if first[i:i + 4] != second[i:i + 4])
    check(label, different == 0, '%d/%d pixels differ' % (different, w1 * h1))


def main():
    cli, rom = sys.argv[1], sys.argv[2]
    temp = os.environ.get('TEMP', '/tmp')

    listing = run(cli, '--sprites', rom)
    for name, counts in BANK_COUNTS.items():
        match = re.search(r'%s\s+0x([0-9A-F]+)\s+anims (\d+)\s+frames (\d+)\s+oam (\d+)\s+tiles (\d+)'
                          r'\s+pals (\d+)' % re.escape(name), listing)
        if not match:
            check('bank %s detected' % ASCII_LABELS[name], False, 'not found in --sprites output')
            continue
        got = tuple(int(match.group(i)) for i in range(2, 7))
        check('bank %s counts' % ASCII_LABELS[name], got == counts,
              'got %s want %s' % (got, counts))

    summary = re.search(r'widgets (\d+)', listing)
    widgets = int(summary.group(1)) if summary else 0
    check('widget banks >= 51', widgets >= 51, 'found %d widgets' % widgets)

    for label, bank, frame, expect in (
            ('portrait 26 size', 0, 26, '64x72'),
            ('item 0 size', 1, 0, '16x16'),
            ('character frame 411 size', 2, 411, '24x40'),
            ('character frame 414 size', 2, 414, '24x40')):
        out = run(cli, '--sprite-png', rom, str(bank), str(frame), 'nul')
        match = re.search(r'\((\d+x\d+)', out)
        check(label, bool(match) and match.group(1) == expect,
              'got %s want %s' % (match.group(1) if match else 'nothing', expect))

    info = run(cli, '--sprite-frame', rom, '2', '411')
    check('frame 411 parameters',
          'oam 985+6' in info and 'tile 4969+14' in info and 'col 3+1' in info, info.strip())
    check('frame 411 addresses', '0x08350278' in info and '0x083E7F7C' in info, info.strip())

    pairs74 = re.findall(r'frame (\d+)\s+time (\d+)', run(cli, '--sprite-anim', rom, '2', '74'))
    frames74 = [int(pair[0]) for pair in pairs74]
    times74 = [int(pair[1]) for pair in pairs74]
    check('character anim 74 frames', frames74 == [87, 88, 90, 89], '%s' % frames74)
    check('character anim 74 timing', set(times74) == {12}, '%s' % times74)

    frames70 = [int(match) for match in
                re.findall(r'frame (\d+)\s+time', run(cli, '--sprite-anim', rom, '2', '70'))]
    check('character anim 70 frames', frames70 == [84, 85, 86, 85, 86, 84], '%s' % frames70)

    for label, bank, frame, reference in (
            ('render frame 411 (left facing)', 2, 411, 'frame_411.png'),
            ('render frame 414 (hflip)', 2, 414, 'frame_414.png'),
            ('render portrait 26', 0, 26, 'portrait_26.png'),
            ('render item 0', 1, 0, 'item_0.png')):
        out = os.path.join(temp, 'hm_sprite_check.png')
        run(cli, '--sprite-png', rom, str(bank), str(frame), out)
        compare_with_reference(label, out, os.path.join(REF, reference))

    print()
    print('%d failures' % len(FAILURES))
    return 1 if FAILURES else 0


if __name__ == '__main__':
    sys.exit(main())
