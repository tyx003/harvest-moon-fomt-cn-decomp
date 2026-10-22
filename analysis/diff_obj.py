"""对比某个已补丁对象与 CN ROM 的 .text，按函数汇总差异。

用法：python diff_obj.py <obj_name>
"""
import csv, os, sys, subprocess, struct

ANA = r'D:\Gba\analysis'
ROM = r'D:\Gba\HMCN.gba'
obj = sys.argv[1]
name = os.path.splitext(os.path.basename(obj))[0]

row = None
for r in csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')):
    if r['obj'].replace('\\', '/') == obj:
        row = r
        break
assert row, obj
start = int(row['cn_start'], 16) - 0x08000000
size = int(row['us_size'])

o = os.path.join(r'D:\Gba\recon\fomt_cn\cn_obj', name + '_cn.o')
if not os.path.exists(o):
    o = os.path.join(r'D:\Gba\ref\fomt\build', os.path.splitext(obj)[0] + '.o')
b = os.path.join(ANA, 'tmp_mig2', 'd.bin')
subprocess.run(['arm-none-eabi-objcopy', '-O', 'binary', '--only-section=.text', o, b], check=True)
t = open(b, 'rb').read()
c = open(ROM, 'rb').read()
rom = c[start:start + len(t)]

# 符号表（按地址排序）
nm = subprocess.run(['arm-none-eabi-nm', '-n', o], capture_output=True, text=True).stdout
syms = []
for line in nm.splitlines():
    p = line.split()
    if len(p) == 3 and p[1] in 'TtWw':
        syms.append((int(p[0], 16), p[2]))

diffs = [i for i in range(len(t)) if t[i] != rom[i]]
print('%s  size=%d  diff=%d' % (obj, len(t), len(diffs)))
runs = []
for i in diffs:
    if runs and i == runs[-1][1] + 1:
        runs[-1][1] = i
    else:
        runs.append([i, i])

def func_of(off):
    last = '?'
    for a, n in syms:
        if a <= off:
            last = n
        else:
            break
    return last

cur = {}
for a, z in runs:
    f = func_of(a)
    cur.setdefault(f, 0)
    cur[f] += z - a + 1
for f, n in sorted(cur.items(), key=lambda x: -x[1]):
    print('   %-40s %4d 字节' % (f, n))
print('\n前 12 段:')
for a, z in runs[:12]:
    print('   +0x%04X..0x%04X  %-30s rom=%s our=%s' % (a, z, func_of(a), rom[a:z+1].hex(), t[a:z+1].hex()))
