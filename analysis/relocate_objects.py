"""重新估计 object 在 CN ROM 里的起点：用 object 内多个 24 字节窗口投票。"""
import os, struct, subprocess, sys
from collections import Counter, defaultdict

CN = open(r'D:\Gba\HMCN.gba', 'rb').read()
OBJCOPY = r'C:\ARMGNU\bin\arm-none-eabi-objcopy.exe'
SIZE    = r'C:\ARMGNU\bin\arm-none-eabi-size.exe'
BUILD   = r'D:\Gba\ref\fomt\build'
TMP     = r'D:\Gba\analysis\_tx.bin'
LO, HI  = 0xC0, 0xE7A40
WIN     = 24

def text_bytes(path):
    if os.path.exists(TMP):
        os.remove(TMP)
    subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', path, TMP], capture_output=True)
    if not os.path.exists(TMP):
        return b''
    d = open(TMP, 'rb').read()
    os.remove(TMP)
    return d

def candidates(data):
    votes = Counter()
    n = 0
    seen = 0
    for off in range(0x20, max(0x21, len(data) - WIN), 0x20):
        key = data[off:off + WIN]
        hits = []
        i = CN.find(key, LO, HI)
        while i >= 0 and len(hits) < 2:
            hits.append(i); i = CN.find(key, i + 1, HI)
        if len(hits) != 1:
            continue
        votes[hits[0] - off] += 1
        seen += 1
    return votes, seen

targets = sys.argv[1:] or sorted(
    os.path.relpath(os.path.join(r, f), BUILD).replace(chr(92), '/')
    for r, _, fs in os.walk(BUILD) for f in fs if f.endswith('.o'))

out = []
for obj in targets:
    p = os.path.join(BUILD, obj)
    if not os.path.exists(p):
        continue
    data = text_bytes(p)
    if len(data) < WIN + 0x20:
        continue
    votes, seen = candidates(data)
    if not votes:
        out.append((obj, None, 0, seen))
        continue
    best, cnt = votes.most_common(1)[0]
    out.append((obj, best + 0x08000000, cnt, seen))

with open(r'D:\Gba\analysis\object_relocations.txt', 'w', encoding='utf-8', newline='\n') as fp:
    fp.write('# obj  estimated CN start  votes/seen\n')
    for obj, addr, cnt, seen in out:
        if addr:
            fp.write('%-44s 0x%08X  %d/%d\n' % (obj, addr, cnt, seen))
        else:
            fp.write('%-44s %-10s  0/%d\n' % (obj, '-', seen))
print('done', len(out))
