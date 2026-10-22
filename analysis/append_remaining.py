import csv, os

ANA = r'D:\Gba\analysis'
MD = r'D:\Gba\recon\MIGRATED.md'
rows = list(csv.DictReader(open(os.path.join(ANA, 'cn_obj_match.csv'), encoding='utf-8')))

placed = set()
for l in open(os.path.join(ANA, 'placements.txt'), encoding='utf-8'):
    l = l.strip()
    if not l or l.startswith('#'):
        continue
    o = l.split()[2]
    base = os.path.splitext(o[3:] if o.startswith('cn:') else o)[0]
    if base.endswith('_cn'):
        base = base[:-3]
    placed.add(os.path.basename(base))

rem = [r for r in rows
       if os.path.splitext(os.path.basename(r['obj'].replace('\\', '/')))[0] not in placed
       and not ('libgcc.a(' in r['obj'] and 'libgcc_call_via' in placed)]

WHY = {
    'src/new.o': 'CN 版结构不同：CN 里只有 0x30 字节，紧接 pure_virtual',
    'src/m4a_1.o': '缺 `.s`，需从 `m4a.c` 重新生成',
    'src/m4a.o': '`0xD2BB9` 一处真实差异',
    'src/barn.o': '真实代码差异 68 字节',
    'src/code_0800E2E4.o': '真实代码差异 3 字节（`x*3+y` vs `(x>>3)-y`）',
    'asm/intro_scene.o': '真实差异 3067 字节',
    'asm/new_game.o': '起点存疑（0.48）+ 真实差异',
    'asm/game_state.o': '真实差异 48558 字节（起点已确认正确）',
    'asm/code_0803A8A4.o': '真实差异 8730 字节（起点已确认正确）',
    'asm/code_0803EE94.o': '真实差异 280116 字节（主体是数据）',
    'asm/code_809E804.o': '真实差异 112338 字节（主体是数据）',
}

lines = ['', '---', '', '## 四、尚未迁移（12 个）', '',
         '| # | object | USA 起点 | 大小 | CN 起点 | match | 卡在哪 |',
         '|---|---|---|---|---|---|---|']
total = 0
for i, r in enumerate(rem, 1):
    obj = r['obj'].replace('\\', '/')
    total += int(r['us_size'])
    lines.append('| %d | `%s` | `%s` | `%s` | `%s` | %s | %s |' % (
        i, obj, r['us_start'], r['us_size'], r['cn_start'] or '?', r['match'],
        WHY.get(obj, '起点错 / 缺符号')))
lines.append('')
lines.append('合计字节：**%d**（0x%X）' % (total, total))
lines.append('')

s = open(MD, encoding='utf-8').read()
i = s.find('## 四、')
if i >= 0:
    s = s[:i]
s = s.rstrip() + '\n' + '\n'.join(lines)
open(MD, 'w', encoding='utf-8', newline='\n').write(s)
print('remaining', len(rem), 'bytes', total)
