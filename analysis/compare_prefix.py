"""比较「部分完成」对象的 .text 前缀。

用法：
    python analysis/compare_prefix.py <ours.o> <ref.o>
"""
import os
import subprocess
import sys

OBJCOPY = 'C:/ARMGNU/bin/arm-none-eabi-objcopy.exe'


def text(path):
    out = path + '.bin'
    subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', path, out],
                   check=True)
    return open(out, 'rb').read()


def main():
    ours = text(sys.argv[1])
    ref = text(sys.argv[2])
    n = min(len(ours), len(ref))
    d = [i for i in range(n) if ours[i] != ref[i]]
    print('ours %d / ref %d，已比较 %d，差异 %d' % (len(ours), len(ref), n, len(d)))
    if len(ours) > len(ref):
        print('警告：ours 比 ref 长，可能多写了函数')
    if d:
        i = d[0]
        print('首个差异 +0x%X' % i)
        print('  ours %s' % ours[max(0, i - 6):i + 10].hex(' '))
        print('  ref  %s' % ref[max(0, i - 6):i + 10].hex(' '))
        return 1
    print('前缀一致 -> 已完成的函数全部匹配')
    return 0


if __name__ == '__main__':
    sys.exit(main())
