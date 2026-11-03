import os

STAN = r'D:\Gba\ref\fomt'
PL = r'D:\Gba\analysis\placements.txt'
OUT = r'D:\Gba\recon\MIGRATED.md'

CN_SRC = {
    'scene_cn': 'src/scene.cc',
    'item_cn': 'src/item.cc',
    'script_engine_cn': 'src/script_engine.cc',
    'main_cn': 'asm/main.s',
    'interrupt_cn': 'asm/interrupt.s',
    'sram_proxy_2_cn': 'asm/sram_proxy_2.s',
    'game_scene_cn': 'asm/game_scene.s',
    'hardware_cn': 'asm/hardware.s',
    'code_actor_0809BFE8_cn': 'asm/code_actor_0809BFE8.s',
    'code_entities_cn': 'asm/code_entities.s',
    'code_entities_080320DC_cn': 'asm/code_entities_080320DC.s',
    'code_entities_08034CEC_cn': 'asm/code_entities_08034CEC.s',
    'libgcc_call_via': 'tools/agbcc/lib/libgcc.a(_call_via_rX.o)',
    'code_0800E2E4_cn': 'src/code_0800E2E4.cc',
}

rows = []
for l in open(PL, encoding='utf-8'):
    l = l.strip()
    if not l or l.startswith('#'):
        continue
    f = l.split()
    addr = int(f[0], 16); size = int(f[1], 16); obj = f[2]
    sec = f[3] if len(f) > 3 else '.text'
    rows.append((addr, size, obj, sec))
rows.sort()

def src_of(obj):
    """返回 (源路径, 构建方式, 分类)；分类 = 'cpp' / 'asm' / 'bin'"""
    root = r'D:\Gba'
    if obj.startswith('cn:'):
        name = obj[3:]
        base = os.path.splitext(name)[0]
        if os.path.exists(os.path.join(root, 'recon', 'fomt_cn', 'cn_src', base + '.s')):
            return CN_SRC.get(base, 'cn_src/%s.s' % base), 'cn_src 汇编', 'asm'
        # cn_obj 里没有对应源码 -> 预编译对象
        if base in ('field_cn', 'script_engine_cn', 'barn_cn', 'libgcc_call_via'):
            return name, '预编译', 'bin'
        return name, 'cn_obj', 'bin'
    base = os.path.splitext(obj)[0]
    for ext in ('.cc', '.c', '.s'):
        p = os.path.join(root, base + ext)
        if os.path.exists(p):
            kind = 'cpp' if ext in ('.cc', '.c') else 'asm'
            return base + ext, '编译', kind
    return '?', '?', 'asm'

cpp, asm_, data, bins = [], [], [], []
for addr, size, obj, sec in rows:
    src, how, kind = src_of(obj)
    item = ('0x%08X' % addr, '0x%X' % size, obj, src, how)
    if sec != '.text':
        data.append(item)
    elif kind == 'cpp':
        cpp.append(item)
    elif kind == 'bin':
        bins.append(item)
    else:
        asm_.append(item)

lines = []
lines.append('# 已迁移 object 清单（全部通过 `make compare`）\n')
lines.append('- 校验：`cd recon/fomt_cn && make clean && make && make compare` → `hmcn.gba: OK`')
lines.append('- 同步：`cd ref/fomt && make && make compare` → `fomt.gba: OK`')
lines.append('- 总计 **%d 条 placement**（C++ %d + 汇编 %d + 预编译 %d）+ %d 个 `.rodata` 数据段'
             % (len(cpp) + len(asm_) + len(bins), len(cpp), len(asm_), len(bins), len(data)))
lines.append('- 时间：2026-10-22 19:30\n')
lines.append('## 两张表的区别\n')
lines.append('`placements.txt` 里写的是**构建产物（.o）的路径**，不是源文件。')
lines.append('例如 `src/actor.o` 指的是 `ref/fomt/build/src/actor.o`，')
lines.append('它由 `ref/fomt/src/actor.cc` 编译而来；`asm/scene.o` 由 `ref/fomt/asm/scene.s` 汇编而来。')
lines.append('下面的「源文件」列才是真正对应到 Stan 仓库里的源。\n')
lines.append('- **常规**：源文件直接交给工具链编译/汇编后链接')
lines.append('- **CN 自建**：源文件与 USA 同构，但数据地址全部搬到 CN 位置，')
lines.append('  用 §10-C4/C5 的办法重新生成 `.o`（放在 `recon/fomt_cn/cn_obj/`）\n')

def table(title, items):
    lines.append('---\n')
    lines.append('## %s（%d 个）\n' % (title, len(items)))
    lines.append('| # | CN 地址 | 大小 | placements 里的对象 | 源文件 | 方式 |')
    lines.append('|---|---|---|---|---|---|')
    for i, (a, s, o, src, how) in enumerate(items, 1):
        lines.append('| %d | `%s` | `%s` | `%s` | `%s` | %s |' % (i, a, s, o, src, how))
    lines.append('')

table('一、C++ 源（.cc）', cpp)
table('二、汇编源（.s）', asm_)
if bins:
    table('三、预编译对象（无源码 / 源码+补丁）', bins)
if data:
    table('四、随对象迁移的 .rodata', data)

open(OUT, 'w', encoding='utf-8', newline='\n').write('\n'.join(lines) + '\n')
print('cpp', len(cpp), 'asm', len(asm_), 'data', len(data))
