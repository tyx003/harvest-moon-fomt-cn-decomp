"""生成 docs/PROVENANCE.md：逐对象说明它是以什么形式进入 ROM 的。"""
import csv
import os

ROOT = r'D:\Gba'
ARCH = os.path.join(ROOT, 'archive')
CN = os.path.join(ARCH, 'recon', 'fomt_cn')

rows = {}
for r in csv.DictReader(open(os.path.join(ROOT, 'analysis', 'cn_obj_match.csv'), encoding='utf-8')):
    rows[r['obj'].replace(chr(92), '/')] = r

placements = []
for line in open(os.path.join(ARCH, 'analysis', 'data', 'placements.txt'), encoding='utf-8'):
    line = line.strip()
    if not line:
        continue
    f = line.split()
    placements.append((int(f[0], 16), int(f[1], 16), f[2]))

cn_src = {f[:-2] for f in os.listdir(os.path.join(CN, 'cn_src')) if f.endswith('.s')}
cn_obj = {f[:-2] for f in os.listdir(os.path.join(CN, 'cn_obj')) if f.endswith('.o')}

lines = ['# 逐对象来源清单', '',
         '> 自动生成（`tools/gen_provenance.py` 的思路），说明每个代码对象以什么形式进入 ROM。',
         '> 三类：**编译**（每次从源码编）、**汇编源**（汉化版 `.s`）、**二进制**（预编译 `.o` 或整体 `.incbin`）。', '']

compiled, asm_src, prebuilt = [], [], []
for addr, size, spec in placements:
    if spec.startswith('cn:'):
        base = spec[3:]
        name = base[:-2]
        if name in cn_src:
            asm_src.append((addr, size, name, 'cn_src/%s.s' % name))
        else:
            prebuilt.append((addr, size, name, 'cn_obj/%s' % base))
    elif spec.startswith('src/') or spec.startswith('asm/'):
        compiled.append((addr, size, spec, spec[:-2]))


def table(title, items, note):
    out = ['## %s（%d 个，%d 字节）' % (title, len(items), sum(i[1] for i in items)), '', '| 地址 | 大小 | 对象 | 来源 |', '|---|---|---|---|']
    for a, s, n, src in sorted(items):
        out.append('| `0x%08X` | `0x%X` | `%s` | `%s` |' % (a, s, n, src))
    out += ['', note, '']
    return out


lines += table('一、源码编译', compiled,
               '来自仓库根目录的 `src/`、`asm/`，每次 `make` 重新编译。')
lines += table('二、汉化版汇编源', asm_src,
               '放在 `recon/fomt_cn/cn_src/`，是对上游 `.s` 做了**冻结字节同步**后的版本。')
lines += table('三、预编译二进制', prebuilt,
               '没有可用源码，直接放 `.o`。原因见 `docs/REMAINING_9.md`。')

# 未迁移
unmig = []
placed_keys = {os.path.basename(s[2])[:-2] for s in []}
placed_names = set()
for _, _, spec in placements:
    if spec.startswith('cn:'):
        placed_names.add(spec[3:].replace('_cn.o', ''))
    else:
        placed_names.add(os.path.basename(spec)[:-2])

for o, r in sorted(rows.items()):
    if os.path.basename(o)[:-2] in placed_names:
        continue
    if 'libgcc' in o:
        continue
    unmig.append((int(r['cn_start'], 16), int(r['us_size']), o))

out = ['## 四、未迁移（整体 `.incbin`）（%d 个，%d 字节）' % (len(unmig), sum(i[1] for i in unmig)), '',
       '| CN 地址 | 大小 | 对象 | 说明 |', '|---|---|---|---|']
NOTE = {
    'asm/code_0803EE94.o': '代码+压缩数据混合块',
    'asm/code_809E804.o': '代码+压缩数据混合块',
    'asm/game_state.o': '代码+数据混合块',
    'asm/code_0803A8A4.o': '代码+数据混合块',
    'asm/new_game.o': '代码+数据混合块',
    'asm/intro_scene.o': '纯代码，需整函数重转录',
    'src/barn.o': '纯代码，`AttemptBirth` 逻辑不同',
    'src/new.o': '结构不同（被切成两处），收益仅 156 字节',
}
for a, s, n in sorted(unmig):
    out.append('| `0x%08X` | `%d` | `%s` | %s |' % (a, s, n, NOTE.get(n, '')))
out += ['']
lines += out

lines += ['## 统计', '',
          '| 形式 | 文件数 | 字节 | 占 64 个代码对象 |',
          '|---|---|---|---|',
          '| 源码编译 | %d | %d | %.1f%% |' % (len(compiled), sum(i[1] for i in compiled), 100 * sum(i[1] for i in compiled) / 866868),
          '| 汇编源 | %d | %d | %.1f%% |' % (len(asm_src), sum(i[1] for i in asm_src), 100 * sum(i[1] for i in asm_src) / 866868),
          '| 预编译 | %d | %d | %.1f%% |' % (len(prebuilt), sum(i[1] for i in prebuilt), 100 * sum(i[1] for i in prebuilt) / 866868),
          '| 未迁移 | %d | %d | %.1f%% |' % (len(unmig), sum(i[1] for i in unmig), 100 * sum(i[1] for i in unmig) / 866868),
          '', '> 注意「未迁移」里大部分字节其实是压缩数据，不是机器码。',
          '> 按代码/数据拆分，未迁移的 695 KB 中只有约 130 KB 是代码。', '']

dst = os.path.join(ARCH, 'docs', 'PROVENANCE.md')
os.makedirs(os.path.dirname(dst), exist_ok=True)
open(dst, 'w', encoding='utf-8', newline='\n').write('\n'.join(lines))
print('写出', dst, len(lines), '行')
