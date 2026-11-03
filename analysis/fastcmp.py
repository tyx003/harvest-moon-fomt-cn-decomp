"""快速迭代：编译某个 src/*.cc，和对应的 cn 对象逐字节对比，报告首个差异。"""
import os
import subprocess
import sys

ENV = dict(os.environ)
ENV['PATH'] = r'C:\msys64\usr\bin;C:\ARMGNU\bin;' + ENV.get('PATH', '')
TREE = r'D:\Gba\recon\fomt_cn'


def build(obj):
    subprocess.run([r'C:\msys64\usr\bin\make.exe', 'build/' + obj],
                   cwd=TREE, env=ENV, capture_output=True)


def text(obj):
    o = os.path.join(TREE, 'build', obj)
    b = o + '.bin'
    subprocess.run([r'C:\ARMGNU\bin\arm-none-eabi-objcopy.exe', '-O', 'binary',
                    '--only-section=.text', o, b], env=ENV, check=True)
    return open(b, 'rb').read()


def cmp(ours_obj, ref_obj):
    build(ours_obj)
    a = text(ours_obj)
    b = text(ref_obj)
    n = min(len(a), len(b))
    d = [i for i in range(n) if a[i] != b[i]]
    print('%s vs %s : ours %d, ref %d, 差异 %d' % (ours_obj, ref_obj, len(a), len(b), len(d)))
    if d:
        i = d[0]
        print('  首个差异 +0x%X' % i)
        print('  ours %s' % a[max(0, i - 6):i + 10].hex(' '))
        print('  ref  %s' % b[max(0, i - 6):i + 10].hex(' '))
        print('  其余差异位置: %s' % [hex(x) for x in d[:12]])
    return len(d)


if __name__ == '__main__':
    cmp(sys.argv[1], sys.argv[2])
