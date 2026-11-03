"""Generate the CN ROM build: assets/*.s + fomt_cn.lds + Makefile.

模型
----
整个 8 MiB ROM 被切成若干"段"：
  * fill   —— 从 HMCN.gba 用 `.incbin` 取字节（没有迁移的代码/数据）
  * obj    —— 某个 Stan 目标文件的某个 section（已确认逐字节一致）
placement 可以落在任何位置（代码区或数据区），所以同一个模型能同时处理
`.text` 和 `.rodata`。

代码区的 fill 会按 CN 函数边界切段并打标签 → 段内相对符号 → ld 不会生成
veneer（.text.__stub）。于是任何时刻 `make compare` 都必须是 OK。
"""
import os, re, csv

ROM  = r'D:\Gba\HMCN.gba'
OUT  = r'D:\Gba\recon\fomt_cn'
ADIR = os.path.join(OUT, 'assets')
ANA  = r'D:\Gba\analysis'
os.makedirs(ADIR, exist_ok=True)
d = open(ROM, 'rb').read()
assert len(d) == 0x800000

CODE_END = 0x0E7A40
SIZE     = 0x800000
IDENT    = re.compile(r'[A-Za-z_][A-Za-z0-9_$.]*$')

# ---------------- placements ----------------
def load_placements():
    p = os.path.join(ANA, 'placements.txt')
    out = []
    if os.path.exists(p):
        for l in open(p, encoding='utf-8'):
            l = l.strip()
            if not l or l.startswith('#'):
                continue
            f = l.split()
            a, s, o = int(f[0], 16), int(f[1], 16), f[2]
            sec = f[3] if len(f) > 3 else '.text'
            out.append((a - 0x08000000, s, o, sec))
    return sorted(out)

PLACEMENTS = load_placements()

# ---------------- regions ----------------
REGIONS = [
    (0x000000, 0x0000C0, '00_header',  'gRomHeader'),
    (0x0000C0, CODE_END, '01_code',    None),
    (CODE_END, 0x0F0000, '02_rodata',  'gUnk_080E7A40'),
    (0x0F0000, 0x4E0CE0, '03_gfx',     'gGfx_080F0000'),
    (0x4E0CE0, 0x7515A8, '04_event',   None),
    (0x7515A8, 0x75B900, '05_unk',     'gUnk_087515A8'),
    (0x75B900, 0x77F610, '06_font',    'gFont_CN'),
    (0x77F610, 0x77FE58, '07_iwram',   'gIwramImage'),
    (0x77FE58, 0x780000, '08_pad1',    'gUnk_0877FE58'),
    (0x780000, 0x792D20, '09_boot',    'gBootPatch'),
    (0x792D20, 0x7B0000, '0A_pad2',    'gUnk_08792D20'),
    (0x7B0000, 0x7BB100, '0B_unknown', 'gUnk_087B0000'),
    (0x7BB100, 0x800000, '0C_pad3',    'gUnk_087BB100'),
]
assert REGIONS[0][0] == 0 and REGIONS[-1][1] == SIZE
for i in range(len(REGIONS) - 1):
    assert REGIONS[i][1] == REGIONS[i + 1][0]

def region_of(off):
    for r in REGIONS:
        if r[0] <= off < r[1]:
            return r
    return REGIONS[-1]

# ---------------- CN 符号（代码区打标签用）----------------
syms = {}
for f in ('cn_us_functions.csv', 'cn_us_functions2.csv', 'cn_us_functions3.csv'):
    fp = os.path.join(ANA, f)
    if not os.path.exists(fp):
        continue
    for r in csv.DictReader(open(fp, encoding='utf-8')):
        if r.get('cn_addr') and r.get('name') and IDENT.match(r['name']):
            syms[r['name']] = int(r['cn_addr'], 16) - 0x08000000

# ---- 已迁移 object 内的符号：用 object 精确起点重算（比插值可靠）----
_map_lines = open(r'D:\Gba\ref\fomt\fomt.map', encoding='utf-8', errors='replace').read().splitlines()
_ml_i = next(k for k, l in enumerate(_map_lines) if l.startswith('.rom '))
_us_text = {}          # obj -> (start, size)
_us_syms = {}          # obj -> [(us_addr, name)]
_cur = None
for _l in _map_lines[_ml_i:]:
    _m = re.match(r'\s*\.([\w.]+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', _l)
    if _m:
        _cur = (_m.group(4), _m.group(1))
        if _m.group(1).startswith('text'):
            _us_text[_m.group(4)] = (int(_m.group(2), 16), int(_m.group(3), 16))
            _us_syms.setdefault(_m.group(4), [])
        continue
    _m2 = re.match(r'\s+0x([0-9a-f]{8})\s+(\S+)$', _l)
    if _m2 and _cur and _cur[1].startswith('text'):
        _us_syms.setdefault(_cur[0], []).append((int(_m2.group(1), 16), _m2.group(2)))
    elif _l.startswith('.iwram'):
        break

_rebased = 0
# (a) 已迁移 object：用它自己的精确起点重算（最高优先级）
_rebased_objs = {}
for off, sz, obj, sec in PLACEMENTS:
    if sec != '.text' or obj not in _us_text:
        continue
    _rebased_objs[obj] = off
# (b) 未迁移 object：用 cn_obj_match.csv 里实测的 object 起点（匹配率 ≥0.9）
_obj_cn = {}
_cm = os.path.join(ANA, 'cn_obj_match.csv')
if os.path.exists(_cm):
    for r in csv.DictReader(open(_cm, encoding='utf-8')):
        if not r['cn_start'] or not r['us_size']:
            continue
        if float(r['match']) >= 0.90:
            _obj_cn[r['obj'].replace(chr(92), '/')] = int(r['cn_start'], 16)

def _in_hole(a):
    return any(off <= a < off + sz for off, sz, _, _ in PLACEMENTS)

_known = []      # (us_start, delta)
for obj, (us_start, us_size) in _us_text.items():
    if obj in _rebased_objs:
        _known.append((us_start, _rebased_objs[obj] - us_start))
    elif obj in _obj_cn:
        _known.append((us_start, _obj_cn[obj] - us_start))
_known.sort()

def _nearest_delta(us_start):
    if not _known:
        return 0
    best = min(_known, key=lambda t: abs(t[0] - us_start))
    return best[1]

for obj, (us_start, us_size) in _us_text.items():
    if obj in _rebased_objs:
        delta = _rebased_objs[obj] - us_start
        strict = True          # 已迁移：无条件覆盖
    elif obj in _obj_cn:
        delta = _obj_cn[obj] - us_start
        strict = False         # 未迁移：地址跑飞就退回 CSV
    else:
        delta = _nearest_delta(us_start)   # 起点未知：用最近 object 的 delta
        strict = False
    for us_addr, name in _us_syms.get(obj, []):
        if not IDENT.match(name):
            continue
        cand = us_addr + delta
        if strict or (0xC0 <= cand < CODE_END and not _in_hole(cand)):
            syms[name] = cand
            _rebased += 1
        else:
            syms.setdefault(name, cand)     # 保证至少有个定义（ABS 兜底）

# 任何 USA 里有、但目前还没定义的符号，都补一个（防止 undefined reference）
for _obj, (_us_start, _us_size) in _us_text.items():
    _d = _nearest_delta(_us_start)
    for _ua, _n in _us_syms.get(_obj, []):
        if IDENT.match(_n) and _n not in syms:
            syms[_n] = _ua + _d

label_points = {}
# 人工/自动修正的符号地址（最高优先级）
#   >= 0x08000000 : ROM 地址 -> 打标签
#   <  0x08000000 : RAM/常量 -> 直接进绝对符号表
_ovr = os.path.join(ANA, 'symbol_overrides.txt')
RAM_OVR = {}
if os.path.exists(_ovr):
    for _l in open(_ovr, encoding='utf-8'):
        _f = _l.split()
        if len(_f) >= 2 and IDENT.match(_f[0]):
            _v = int(_f[1], 16)
            if _v >= 0x08000000 and (_v & 1) == 0:
                syms[_f[0]] = _v - 0x08000000
            else:
                RAM_OVR[_f[0]] = _v      # RAM 地址 / 带 Thumb 位的函数指针

for n, a in syms.items():
    label_points.setdefault(a, []).append(n)

# 事件脚本块标签
riff = [m.start() for m in re.finditer(b'RIFF', d) if 0x4E0CE0 <= m.start() < 0x7515A8]
for k, p in enumerate(riff):
    label_points.setdefault(p, []).append('evt_%04d' % k)
# 区域起始符号
for off, end, name, label in REGIONS:
    if label:
        label_points.setdefault(off, []).append(label)

# ---------------- 切段 ----------------
cuts = set([0, SIZE])
for off, end, name, label in REGIONS:
    cuts.add(off); cuts.add(end)
for off, sz, obj, sec in PLACEMENTS:
    assert 0 <= off and off + sz <= SIZE, (hex(off), sz)
    cuts.add(off); cuts.add(off + sz)

bounds = sorted(cuts)
plc_at = {off: (sz, obj, sec) for off, sz, obj, sec in PLACEMENTS}

parts = []      # ('fill', start, end, prefix, fname) | ('obj', start, size, obj, sec, name)
idx = 0
for start, end in zip(bounds, bounds[1:]):
    if start in plc_at:
        sz, obj, sec = plc_at[start]
        assert sz == end - start
        parts.append(('obj', start, sz, obj, sec, 'cn_obj_%03d' % idx))
    else:
        reg = region_of(start)
        parts.append(('fill', start, end, reg[2], 'cn_fill_%03d' % idx))
    idx += 1

defined = set()

def write(fname, text):
    with open(os.path.join(ADIR, fname), 'w', encoding='utf-8', newline='\n') as fp:
        fp.write(text)

def emit_fill(start, end, prefix, fname):
    is_code = start < CODE_END
    pts = sorted(a for a in label_points if start <= a < end)
    out = ['@ ' + '=' * 66,
           '@ %s fill 0x%06X-0x%06X (0x%X bytes)' % (prefix, start, end, end - start),
           '@ ' + '=' * 66, '',
           '\t.section .%s,"a",%%progbits' % fname, '']
    cur = start
    for a in pts:
        defined.update(label_points[a])
        if a > cur:
            out.append('\t.incbin "HMCN.gba", 0x%X, 0x%X' % (cur, a - cur))
            out.append('')
        for n in sorted(set(label_points[a])):
            out.append('\t.global %s' % n)
            out.append('\t.thumb_func')
        for n in sorted(set(label_points[a])):
            out.append('%s:' % n)
        out.append('')
        cur = a
    if cur < end:
        out.append('\t.incbin "HMCN.gba", 0x%X, 0x%X' % (cur, end - cur))
        out.append('')
    write(fname + '.s', '\n'.join(out) + '\n')

for f in os.listdir(ADIR):
    if f.startswith(('cn_fill_', '01_code', '0C_pad', '00_header', '02_rodata', '03_gfx',
                     '04_event', '05_unk', '06_font', '07_iwram', '08_pad1', '09_boot',
                     '0A_pad2', '0B_unknown')) and f.endswith('.s'):
        os.remove(os.path.join(ADIR, f))

for p in parts:
    if p[0] == 'fill':
        emit_fill(p[1], p[2], p[3], p[4])

# ---------------- 数据符号表 ----------------
RODATA_DELTA = -0xB60
_usrom = open('D:/Gba/ref/fomt/baserom.gba', 'rb').read()
_cnrom = d
data_syms = {}
_ml = open(r'D:\Gba\ref\fomt\fomt.map', encoding='utf-8', errors='replace').read().splitlines()
_sec = None
for _l in _ml:
    _m = re.match(r'\s*\.([\w.]+)\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', _l)
    if _m:
        _sec = _m.group(1)
        continue
    _m1 = re.match(r'\s*\.([\w.]+)\s*$', _l)
    if _m1:
        _sec = _m1.group(1)
        continue
    _m3 = re.match(r'\s+0x([0-9a-f]{8})\s+0x([0-9a-f]+)\s+(\S+)$', _l)
    if _m3:
        continue
    # 绝对赋值： 0x03000400   gUnk_03000400 = .
    _mabs = re.match(r'\s+0x([0-9a-f]{8})\s+(\S+)\s*=\s*\.', _l)
    if _mabs:
        _n, _addr = _mabs.group(2), int(_mabs.group(1), 16)
        if _n not in data_syms and _n not in syms and IDENT.match(_n):
            data_syms[_n] = _addr        # 绝对符号（IWRAM/EWRAM 布局），地址不变
        continue
    _m2 = re.match(r'\s+0x([0-9a-f]{8})\s+(\S+)$', _l)
    if not _m2 or not _sec:
        continue
    _n, _addr = _m2.group(2), int(_m2.group(1), 16)
    if _n in data_syms or _n in syms or not IDENT.match(_n):
        continue
    if _sec.startswith('rodata') or _sec.startswith('gnu.linkonce.d'):
        data_syms[_n] = _addr + RODATA_DELTA
    elif _sec.startswith('data') or _sec == 'bss' or _sec.endswith('_bss') or _sec == 'iwram':
        data_syms[_n] = _addr        # RAM（0x02xxxxxx / 0x03xxxxxx）不随 ROM 漂移

# 没能在 fill 里落脚的符号（地址落在别的 object 洞里 / 超出范围）→ 用绝对符号兜底
for _n, _a in syms.items():
    if _n not in defined:
        data_syms.setdefault(_n, _a + 0x08000000)

# 沿用 USA lds 里的 = 常量（m4a 的 gSoundInfo 表、音乐播放器数量等）
_lds_path = r'D:\Gba\ref\fomt\fomt.lds'
if os.path.exists(_lds_path):
    for _l in open(_lds_path, encoding='utf-8', errors='replace'):
        _m = re.match(r'\s*([A-Za-z_]\w*)\s*=\s*(0x[0-9A-Fa-f]+|\d+)\s*;', _l)
        if _m:
            _n = _m.group(1)
            _v = int(_m.group(2), 0)
            if _v >= 0x08000000:
                # ROM 地址：先在 CN 里按内容搜索，找不到再退回固定 delta
                _key = _usrom[_v - 0x08000000:_v - 0x08000000 + 16]
                _hit = -1
                if len(_key) == 16:
                    _p = _cnrom.find(_key)
                    if _p >= 0 and _cnrom.find(_key, _p + 1) < 0:
                        _hit = _p
                if os.environ.get('DBG'): print('LDS', _n, hex(_v), 'hit', _hit)
                if _hit >= 0:
                    _v = _hit + 0x08000000
                else:
                    _v += RODATA_DELTA
            data_syms.setdefault(_n, _v)

data_syms.update(RAM_OVR)

# 从 ROM 直接收割到的符号真值（tools/harvest_all.py 生成），优先级最高
_ovr_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'symbol_overrides.txt')
if os.path.exists(_ovr_path):
    _n_ovr = 0
    for _l in open(_ovr_path, encoding='utf-8'):
        if _l.startswith('#') or not _l.strip():
            continue
        _p = _l.split()
        if len(_p) >= 2:
            data_syms[_p[0]] = int(_p[1], 16)
            _n_ovr += 1
    print('symbol overrides: %d' % _n_ovr)

if data_syms:
    _lines = ['@ CN data symbol table (generated)', '\t.syntax unified', '']
    for _n, _a in sorted(data_syms.items()):
        _lines.append('\t.global %s' % _n)
        _lines.append('\t.set %s, 0x%08X' % (_n, _a & 0xFFFFFFFF))
    write('cn_data_syms.s', '\n'.join(_lines) + '\n')

# ---------------- lds ----------------
lds = ['OUTPUT_ARCH(arm)', '', 'MEMORY',
       '{', '    EWRAM (w!x) : ORIGIN = 0x02000000, LENGTH = 256K',
       '    IWRAM (w!x) : ORIGIN = 0x03000000, LENGTH = 32K',
       '    ROM (rx)   : ORIGIN = 0x08000000, LENGTH = 8M', '}', '',
       'SECTIONS', '{']
for p in parts:
    if p[0] == 'fill':
        lds.append('    .%s 0x%08X : { *(.%s) }' % (p[4], 0x08000000 + p[1], p[4]))
    elif p[3].startswith('libgcc:'):
        lds.append('    .%s 0x%08X : { *:%s(%s) }' % (p[5], 0x08000000 + p[1], p[3][7:], p[4]))
    else:
        spec = p[3][3:] if p[3].startswith('cn:') else p[3]
        # 普通对象保留目录前缀（*/src/scene.o），避免和同名对象（*/asm/scene.o）撞车
        pat = os.path.basename(spec) if p[3].startswith('cn:') else spec
        lds.append('    .%s 0x%08X : { */%s(%s) }' % (p[5], 0x08000000 + p[1], pat, p[4]))
lds += [
    '',
    '    .ewram_bss (NOLOAD) : ALIGN(4)',
    '    {',
    '        . = ALIGN(4); */sound_data.o(.sbss);',
    '        . += 0xC80;   /* sound_data 的 .sbss 预留 0xC80 字节 */',
    '        . = ALIGN(4); */m4a.o(.gSoundInfo);',
    '        . = ALIGN(4); */m4a.o(.gMPlayJumpTable);',
    '        . = ALIGN(4); */m4a.o(.gCgbChans);',
    '        . = ALIGN(4); */m4a.o(.gMusicPlayerA);',
    '        . = ALIGN(4); */m4a.o(.gMusicPlayerB);',
    '        . = ALIGN(4); */m4a.o(.gMusicPlayerC);',
    '        . = ALIGN(4); */m4a.o(.gMusicPlayerE);',
    '        . = ALIGN(4); */m4a.o(.gMPlayMemAccArea);',
    '        . = ALIGN(4); */m4a.o(.gMusicPlayerD);',
    '        __ewram_bss_end = .;',
    '    } > EWRAM',
    '',
    '    .bss (NOLOAD) : ALIGN(4)',
    '    {',
    '        . = ALIGN(4); */m4a.o(.bss);',
    '        . = ALIGN(4); */m4a_1.o(.bss);',
    '    } > IWRAM',
    '',
    '    /DISCARD/ : { *(*) }',
    '}',
    '']
with open(os.path.join(OUT, 'fomt_cn.lds'), 'w', encoding='utf-8', newline='\n') as fp:
    fp.write('\n'.join(lds))

# ---------------- Makefile ----------------
_cn_objs = {p[3][3:] for p in parts if p[0] == 'obj' and p[3].startswith('cn:')}
assets = sorted(f for f in os.listdir(ADIR)
                if f.endswith('.s') and (os.path.splitext(f)[0] + '.o') not in _cn_objs)
objs = ' \\\n              '.join('$(BUILD)/%s.o' % os.path.splitext(f)[0] for f in assets)
extra = ' \\\n              '.join(sorted({('$(BUILD)/' + p[3][3:]) if p[3].startswith('cn:')
                                             else ('$(BUILD)/%s' % p[3])
                                             for p in parts if p[0] == 'obj'
                                             and not p[3].startswith('libgcc:')})) or ''
mk = """# CN ROM build harness  (generated by analysis/gen_assets.py)
TOOLS    := ../../vendor
ROM_DIR  := ../..
ROM      := $(ROM_DIR)/HMCN.gba
BUILD    := build
PREFIX   ?= arm-none-eabi-
AS       := $(PREFIX)as
LD       := $(PREFIX)ld
OBJCOPY  := $(PREFIX)objcopy

ASSETS   := $(sort $(wildcard assets/*.s))
OBJS     := $(ASSETS:assets/%%.s=$(BUILD)/%%.o)

EXTRA_OBJS := %s

.PHONY: all compare clean
all: hmcn.gba

$(BUILD)/%%.o: assets/%%.s
	@mkdir -p $(BUILD)
	@echo "AS $<"
	@$(AS) -mcpu=arm7tdmi -I $(ROM_DIR) -I $(TOOLS) $< -o $@

$(BUILD)/%%.o: cn_src/%%.s
	@mkdir -p $(BUILD)
	@echo "AS $<"
	@$(AS) -mcpu=arm7tdmi -I $(ROM_DIR) -I $(TOOLS) $< -o $@

EXE      :=
ifeq ($(OS),Windows_NT)
  EXE := .exe
endif
AGBCC    := $(TOOLS)/agbcc/bin
CC1      := $(AGBCC)/old_agbcc$(EXE)
CC1PLUS  := $(AGBCC)/agbcp$(EXE)
CPP      := $(PREFIX)cpp
INCFLAGS := -I "$(TOOLS)/agbcc/include" -I "$(TOOLS)/libagbc++" -I "$(TOOLS)/libsix/include"
CPPFLAGS := $(INCFLAGS) -iquote $(ROM_DIR) -iquote $(ROM_DIR)/include -Wno-trigraphs -fno-exceptions
CFLAGS   := -g -mthumb-interwork -Wimplicit -Wparentheses -Werror -O2 -fhex-asm
CXXFLAGS := -quiet -fno-exceptions -fno-rtti -fvtable-thunks $(CFLAGS)
ASFLAGS  := $(INCFLAGS) -I $(ROM_DIR) -I $(ROM_DIR)/include -mcpu=arm7tdmi

$(BUILD)/src/%%.o: $(ROM_DIR)/src/%%.c
	@mkdir -p $(dir $@)
	@echo "CC $<"
	@$(CPP) $(CPPFLAGS) $< | $(CC1) $(CFLAGS) -o $(BUILD)/src/$*.s
	@$(TOOLS)/align_sections.sh $(BUILD)/src/$*.s
	@$(AS) $(ASFLAGS) $(BUILD)/src/$*.s -o $@

# field: 17 个函数用 C++ 编译，4 个用 CN ROM 原始字节拼接
$(BUILD)/src/field.o: $(ROM_DIR)/src/field.cc $(ROM_DIR)/analysis/field_cn_blobs.bin
	@mkdir -p $(dir $@)
	@echo "CP $<"
	@$(CPP) $(CPPFLAGS) $< | ($(CC1PLUS) $(CXXFLAGS) -o $(BUILD)/src/field_raw.s || false)
	@$(TOOLS)/align_sections.sh $(BUILD)/src/field_raw.s
	@python $(ROM_DIR)/analysis/splice_field_cn.py $(BUILD)/src/field_raw.s $(BUILD)/src/field.s $(ROM_DIR)/analysis/field_cn_blobs.bin
	@$(AS) $(ASFLAGS) $(BUILD)/src/field.s -o $@

$(BUILD)/src/%%.o: $(ROM_DIR)/src/%%.cc
	@mkdir -p $(dir $@)
	@echo "CP $<"
	@$(CPP) $(CPPFLAGS) $< | ($(CC1PLUS) $(CXXFLAGS) -o $(BUILD)/src/$*.s || false)
	@$(TOOLS)/align_sections.sh $(BUILD)/src/$*.s
	@$(AS) $(ASFLAGS) $(BUILD)/src/$*.s -o $@

$(BUILD)/src/%%.o: $(ROM_DIR)/src/%%.s
	@mkdir -p $(dir $@)
	@echo "AS $<"
	@$(AS) $(ASFLAGS) $< -o $@

$(BUILD)/asm/%%.o: $(ROM_DIR)/asm/%%.s
	@mkdir -p $(dir $@)
	@echo "AS $<"
	@$(AS) $(ASFLAGS) $< -o $@


$(BUILD)/%%.o: cn_obj/%%.o
	@mkdir -p $(BUILD)
	@echo "CP $<"
	@cp $< $@

hmcn.elf: $(OBJS) $(EXTRA_OBJS) fomt_cn.lds
	@echo "LD $@"
	@$(LD) --allow-multiple-definition -T fomt_cn.lds -Map hmcn.map -o $@ $(EXTRA_OBJS) $(OBJS)

hmcn.gba: hmcn.elf
	@$(OBJCOPY) -O binary $< $@

compare: hmcn.gba
	@cmp hmcn.gba $(ROM) && echo "hmcn.gba: OK"

clean:
	@rm -rf $(BUILD) hmcn.elf hmcn.gba hmcn.map
""" % extra
with open(os.path.join(OUT, 'Makefile'), 'w', encoding='utf-8', newline='\n') as fp:
    fp.write(mk)

print('parts:', len(parts), 'placements:', len(PLACEMENTS),
      'labels:', len(label_points), 'data syms:', len(data_syms))
