"""为每个目标文件的 .rodata 在 CN ROM 里定位地址。

用「中段 48 字节」作 key（避开公共前缀），要求全 ROM 唯一命中；
再用整块字节相似度打分确认。
"""
import os, subprocess

CN = open(r'D:\Gba\HMCN.gba', 'rb').read()
US = open(r'D:\Gba\ref\fomt\baserom.gba', 'rb').read()
OBJCOPY = r'C:\ARMGNU\bin\arm-none-eabi-objcopy.exe'
SIZE    = r'C:\ARMGNU\bin\arm-none-eabi-size.exe'
BUILD   = r'D:\Gba\ref\fomt\build'
TMP     = r'D:\Gba\analysis\_rd.bin'
OUT     = r'D:\Gba\analysis\rodata_candidates.txt'

rows = []
for root, _, files in os.walk(BUILD):
    for fn in files:
        if not fn.endswith('.o'):
            continue
        p = os.path.join(root, fn)
        rel = os.path.relpath(p, BUILD).replace(chr(92), '/')
        out = subprocess.run([SIZE, '-A', p], capture_output=True, text=True).stdout
        sz = 0
        for l in out.splitlines():
            if l.split() and l.split()[0].startswith('.rodata'):
                sz += int(l.split()[1])
        if sz < 8:
            continue
        if os.path.exists(TMP):
            os.remove(TMP)
        subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.rodata', p, TMP],
                       capture_output=True)
        if not os.path.exists(TMP):
            continue
        data = open(TMP, 'rb').read()
        os.remove(TMP)
        if not data:
            continue
        best = None
        for n in (48, 32, 24, 16):
            if len(data) < n + 8:
                continue
            mid = (len(data) - n) // 2
            key = data[mid:mid + n]
            hits = []
            i = CN.find(key, 0, 0x800000)
            while i >= 0 and len(hits) < 3:
                hits.append(i); i = CN.find(key, i + 1, 0x800000)
            if len(hits) == 1:
                cand = hits[0] - mid
                same = sum(1 for x, y in zip(data, CN[cand:cand + len(data)]) if x == y)
                best = (cand, len(data), n, same / len(data))
                break
        if best:
            rows.append((rel, best[0], best[1], best[2], best[3]))

with open(OUT, 'w', encoding='utf-8', newline='\n') as fp:
    fp.write('# obj  CN地址  大小  (key长度, 整块相似度)\n')
    for rel, a, sz, n, frac in sorted(rows):
        fp.write('0x%08X 0x%X %s .rodata   # key %d, %.1f%%\n' % (a + 0x08000000, sz, rel, n, frac * 100))
print('located:', len(rows), 'of objects with .rodata')
