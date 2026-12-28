"""自动补齐未定义符号：把 `func_XXXXXXXX` / `gUnk_XXXXXXXX` / `d_XXXXXXXX` 这类
以地址命名的符号，用 `.set name, 0xADDR` 定义为绝对符号（别名）。

重复「构建 -> 收集未定义 -> 追加 .set -> 重建」直到没有新的。
"""
import re
import subprocess
import sys
from pathlib import Path

sys.stdout.reconfigure(encoding='utf-8')
R = Path(r'D:\Gba')
DST = R / 'recon/fomt_cn/assets/cn_data_syms.s'
PAT = re.compile(r"undefined reference to `([A-Za-z_]\w*_([0-9A-Fa-f]{8}))'")


def build():
    r = subprocess.run([r'C:\\msys64\\usr\\bin\\make.exe', '-C', str(R / 'recon/fomt_cn'), 'compare'],
                       capture_output=True, text=True, encoding='utf-8', errors='replace',
                       env={**__import__('os').environ,
                            'PATH': r'C:\msys64\usr\bin;C:\ARMGNU\bin;' + __import__('os').environ['PATH']})
    return r.returncode, (r.stdout + r.stderr)


for round_ in range(6):
    rc, out = build()
    if rc == 0 and 'OK' in out:
        print('第 %d 轮：构建通过' % (round_ + 1))
        break
    undef = {}
    for m in PAT.finditer(out):
        undef[m.group(1)] = '0x' + m.group(2)
    if not undef:
        print('第 %d 轮：没有可用的地址型未定义符号，剩下的是别的问题' % (round_ + 1))
        print('\n'.join(l for l in out.splitlines() if 'undefined' in l)[:1200])
        break
    t = DST.read_text(encoding='utf-8')
    have = set(re.findall(r'\.set\s+([A-Za-z_]\w*)', t))
    add = {k: v for k, v in undef.items() if k not in have}
    print('第 %d 轮：未定义 %d 个，新增 %d 个' % (round_ + 1, len(undef), len(add)))
    if not add:
        print('  无新增，停止')
        break
    lines = ['', '@ --- 自动补齐的地址别名 ---']
    for k in sorted(add):
        lines.append('\t.global %s' % k)
        lines.append('\t.set %s, %s' % (k, add[k]))
    DST.write_text(t.rstrip('\n') + '\n' + '\n'.join(lines) + '\n', encoding='utf-8')
