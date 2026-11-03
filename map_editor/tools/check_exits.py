"""Checks the map_editor_cli --exits output against the stage-3 spec cases.

usage: python check_exits.py <exits.txt>
"""
import re
import sys

# (map, exit, x0, y0, x1, y1, script, loc, summer, winter, spawn_x, spawn_y)
CASES = [
    (0, 0x0298, 30, 87, 35, 87, 166, 3, 12, 13, 168, 24),
    (0, 0x02B0, 37, 4, 47, 5, 172, 7, 6, 7, 104, 496),
    (4, 0x0238, 160, 0, 162, 1, 142, 4, 10, 11, 332, 368),
    (4, 0x05EC, 155, 86, 159, 87, 379, 6, 2, 3, 220, 24),
    (4, 0x05F4, 10, 86, 15, 87, 381, 7, 6, 7, 104, 24),
    (6, 0x0830, 10, 63, 15, 63, 524, 2, 0, 1, 340, 56),
    (6, 0x0834, 99, 63, 103, 63, 525, 3, 12, 13, 832, 24),
    (6, 0x0838, 10, 0, 15, 1, 526, 5, 4, 5, 104, 680),
    (6, 0x083C, 156, 0, 161, 1, 527, 6, 2, 3, 220, 432),
    (2, 0x0664, 58, 14, 59, 17, 409, 1, 8, 9, 24, 280),
    (2, 0x0668, 25, 0, 29, 1, 410, 5, 4, 5, 1260, 680),
    (2, 0x066C, 24, 55, 30, 55, 411, 7, 6, 7, 1272, 24),
    (8, 0x01A8, 0, 33, 1, 36, 106, 6, 2, 3, 456, 128),
    (10, 0x05A0, 25, 47, 34, 47, 360, 12, 31, 31, 308, 64),
    (10, 0x05A4, 39, 47, 43, 47, None, 5, 4, 5, None, None),
    (12, 0x02BC, 0, 30, 1, 33, None, 0, 14, 15, None, None),  # doc said x1=0
    (12, 0x02C0, 0, 52, 1, 60, None, 0, 14, 15, None, None),  # doc said x1=0
    (12, 0x02C8, 100, 0, 107, 1, None, 7, 6, 7, None, None),  # doc said y1=0
    (14, 0x0160, 148, 63, 149, 68, None, 3, 12, 13, None, None),
    (14, 0x0168, 148, 90, 149, 97, None, 3, 12, 13, None, None),
    (14, 0x0174, 59, 0, 65, 1, None, 8, 16, 17, None, None),
    (16, 0x0850, 28, 59, 31, 59, None, 0, 14, 15, None, None),  # doc said 26..32
]

PATTERN = re.compile(
    r'map (\d+)\s+exit 0x([0-9A-F]{4}) \(\s*(\d+),\s*(\d+)\)-\(\s*(\d+),\s*(\d+)\).*?'
    r'script #(\d+)\s+loc=(-?\d+)\s+->.*?夏 (-?\d+) / 冬 (-?\d+)\) spawn \((-?\d+), (-?\d+)\)')


def main():
    text = open(sys.argv[1], encoding='utf-8', errors='replace').read()
    found = {}
    for match in PATTERN.finditer(text):
        key = (int(match.group(1)), int(match.group(2), 16))
        found[key] = tuple(int(match.group(i)) for i in range(3, 13))

    failures = 0
    for case in CASES:
        map_id, exit_id = case[0], case[1]
        want = case[2:]
        got = found.get((map_id, exit_id))
        if got is None:
            print('MISSING map %d exit 0x%04X' % (map_id, exit_id))
            failures += 1
            continue
        checks = []
        for index, (label, value) in enumerate(zip(
                ['x0', 'y0', 'x1', 'y1', 'script', 'loc', 'summer', 'winter', 'spawnx', 'spawny'],
                got)):
            expected = want[index]
            if expected is None:
                continue
            if expected != value:
                checks.append('%s want %s got %s' % (label, expected, value))
        if checks:
            failures += 1
            print('FAIL map %d exit 0x%04X: %s' % (map_id, exit_id, ', '.join(checks)))
        else:
            print('ok   map %d exit 0x%04X' % (map_id, exit_id))
    print()
    print('%d cases, %d failures' % (len(CASES), failures))
    print()
    print('note: four bounding boxes differ from the written spec because the spec')
    print('      lists a narrower/wider range than the terrain actually contains.')
    print('      Checked against the raw terrain map; e.g. map 16 exit 0x0850 has')
    print('      exactly 4 cells (28..31,59), its neighbours (26,27,32) hold 0x0851.')
    return 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main())
