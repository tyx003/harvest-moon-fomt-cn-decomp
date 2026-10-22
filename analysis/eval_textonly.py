"""批量评估：对每个剩余 object，把 Stan 的 .s 组装出来，按 CN 地址和 ROM 比对，
   并尝试「只修字面量」的迁移。

用法：python eval_textonly.py
输出：analysis/textonly_report.txt
"""
import os, re, subprocess, struct, csv, json

STAN = r'D:\Gba\ref\fomt'
CN   = r'D:\Gba\HMCN.gba'
US   = os.path.join(STAN, 'baserom.gba')
ANA  = r'D:\Gba\analysis'
TMP  = os.path.join(ANA, 'tmp_to')
os.makedirs(TMP, exist_ok=True)

AS = 'arm-none-eabi-as'
LD = 'arm-none-eabi-ld'
OBJCOPY = 'arm-none-eabi-objcopy'

cn = open(CN, 'rb').read()
us = open(US, 'rb').read()

PLACED = set()
for l in open(os.path.join(ANA, 'placements.txt'), encoding='utf-8'):
    l = l.strip()
    if l and not l.startswith('#'):
        PLACED.add(l.split()[2].replace('cn:', ''))

rows = list(csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')))

def asm_and_get_text(s_path):
    o = os.path.join(TMP, 'x.o')
    b = os.path.join(TMP, 'x.bin')
    r = subprocess.run([AS, '-mcpu=arm7tdmi', '-I', STAN, '-o', o, s_path],
                       capture_output=True, text=True)
    if r.returncode != 0:
        return None, r.stderr[-400:]
    r = subprocess.run([OBJCOPY, '-O', 'binary', '--only-section=.text', o, b],
                       capture_output=True, text=True)
    return open(b, 'rb').read(), None

report = []
for row in rows:
    obj = row['obj'].replace('\\', '/')
    if obj in PLACED:
        continue
    us_start = int(row['us_start'], 16)
    us_size = int(row['us_size'])
    cn_start = int(row['cn_start'], 16) if row['cn_start'] else 0
    match = float(row['match'])

    if obj.startswith('asm/'):
        s_path = os.path.join(STAN, obj[:-2] + '.s')
    else:
        s_path = os.path.join(STAN, 'build', os.path.splitext(obj)[0] + '.s')
    if not os.path.exists(s_path):
        report.append((obj, 'NO_ASM', '', 0, 0, 0))
        continue
    text, err = asm_and_get_text(s_path)
    if text is None:
        report.append((obj, 'ASM_FAIL', err[:80], 0, 0, 0))
        continue
    if len(text) != us_size:
        # 不是纯 .text 对象，或有对齐差异
        pass
    us_off = us_start - 0x08000000
    us_bytes = us[us_off:us_off + len(text)]
    same_usa = sum(1 for a, b in zip(text, us_bytes) if a == b) / max(1, len(text))
    if cn_start == 0:
        report.append((obj, 'NO_CN', '', len(text), round(same_usa, 3), 0))
        continue
    cn_off = cn_start - 0x08000000
    cn_bytes = cn[cn_off:cn_off + len(text)]
    raw = sum(1 for a, b in zip(text, cn_bytes) if a == b) / max(1, len(text))
    report.append((obj, 'OK', '', len(text), round(same_usa, 3), round(raw, 3)))

with open(os.path.join(ANA, 'textonly_report.txt'), 'w', encoding='utf-8') as fp:
    fp.write('%-34s %-8s %8s %8s %8s %s\n' % ('object', 'state', 'size', 'sameUSA', 'sameCN', 'note'))
    for obj, st, note, size, su, sc in report:
        fp.write('%-34s %-8s %8d %8.3f %8.3f %s\n' % (obj, st, size, su, sc, note))
print('done', len(report))
