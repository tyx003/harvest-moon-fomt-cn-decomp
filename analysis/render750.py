
import struct, sys
rom = open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB = 0x080F8230
# 字模
TBL = 0x77B76C
mapping = {}
for line in open('D:/Gba/analysis/glyph_map_ocr.csv', encoding='utf-8-sig'):
    p = line.rstrip().split(',')
    if len(p) >= 2 and p[0].isdigit() and p[1]: mapping[int(p[0])] = p[1]
def code2glyph(k):
    o = TBL + k*2
    if o+2 > len(rom): return None
    v = struct.unpack_from('<H', rom, o)[0]
    return None if v == 0xFFFF else v
def c2i(hi, lo):
    if 0x81 <= hi <= 0x9F: k = (hi-0x81)*189 + (lo-0x40)
    elif 0xE0 <= hi <= 0xEA: k = (hi-0xC1)*189 + (lo-0x40)
    else: return None
    return code2glyph(k)
def dec(data):
    out=[]; i=0
    while i < len(data):
        b = data[i]
        if b == 0x05:
            if i+1 < len(data) and data[i+1] == 0x00: break
            i += 2; out.append('\n'); continue
        if b in (0x0D,): i += 1; continue
        if b == 0x0A: i += 1; continue
        if b < 0x80: out.append(chr(b)); i += 1; continue
        if i+1 < len(data):
            g = c2i(b, data[i+1])
            out.append(mapping.get(g,'□') if g is not None else '□'); i += 2
        else: break
    return ''.join(out)
def parts(addr):
    o = addr-0x08000000
    size = u32(addr+4); p = o+12; out={}
    while p < o+8+size:
        tag = rom[p:p+4]; ln = u32(0x08000000+p+4)
        out[tag] = rom[p+8:p+8+ln]; p += 8+ln+(ln%2)
    return out
S = parts(u32(TB + 750*4))
st = S[b'STR ']
cnt = struct.unpack_from('<I', st, 0)[0]
offs = [struct.unpack_from('<I', st, 4+k*4)[0] for k in range(cnt)]
strs = [dec(st[4+cnt*4+offs[k]:(4+cnt*4+offs[k+1]) if k+1<cnt else len(st)]) for k in range(cnt)]

ops = S[b'CODE'][4:]
SZ = {0x13:5,0x14:5,0x17:5,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
ARGS = {0x002:4,0x003:1,0x004:1,0x005:2,0x006:1,0x00A:3,0x00C:1,0x00D:2,0x00F:1,0x010:2,
        0x011:3,0x014:1,0x016:3,0x01F:0,0x020:0,0x021:1,0x022:1,0x023:1,0x024:1,
        0x02C:1,0x02F:1,0x036:1,0x037:1,0x03D:1,0x03F:2,0x026:6,0x027:3,0x028:4,0x029:5,0x02A:6,0x02B:7}
NAMES = {0x000:"nop",0x001:"pop",0x002:"setActorPosition",0x003:"getActorX",0x004:"getActorY",
 0x005:"setActorFacing",0x006:"getActorFacing",0x00A:"actor_00A",0x00C:"actor_00C",
 0x00D:"setActorAnim",0x00F:"disableActor",0x010:"actor_010",0x011:"actor_011",0x012:"cmp",
 0x013:"pushm",0x014:"popm",0x016:"WARP",0x017:"push",0x018:"b",0x019:"blt",0x01A:"bgt",
 0x01B:"beq",0x01C:"bne",0x01D:"bge",0x01E:"ble",0x01F:"talkBegin",0x020:"talkEnd",
 0x021:"talk",0x022:"talk",0x023:"talk",0x024:"talk",0x025:"choice?",0x026:"CHOICE5",
 0x027:"CHOICE2",0x028:"CHOICE3",0x029:"CHOICE4",0x02A:"CHOICE5b",0x02B:"CHOICE6",
 0x02C:"speaker",0x02F:"portrait",0x036:"wait",0x03D:"syscall",0x03F:"cond"}

# 反汇编成指令列表
ins = []
i = 0
while i < len(ops):
    op = ops[i] & 0x7F
    size = SZ.get(op, 1)
    a = None
    if op in (0x13,0x14,0x17,0x24): a = struct.unpack_from('<I', ops, i+1)[0]
    elif op == 0x21: a = struct.unpack_from('<I', ops, i+1)[0]
    elif op == 0x22: a = struct.unpack_from('<H', ops, i+1)[0]
    elif op == 0x23: a = ops[i+1]
    elif 0x18 <= op <= 0x1E: a = struct.unpack_from('<I', ops, i+1)[0]
    ins.append((i, op, size, a))
    i += size

# 分支目标
labels = set()
for (off, op, size, a) in ins:
    if 0x18 <= op <= 0x1E and a is not None: labels.add(a)

# 渲染
OUT = []
OUT.append('='*70)
OUT.append('事件脚本 #750  ——  "优来串门 / 看漫画"')
OUT.append('='*70)
OUT.append('')
OUT.append('【台词表】')
for k, t in enumerate(strs): OUT.append('  [%2d] %s' % (k, t))
OUT.append('')
OUT.append('【执行流程】')
stack = []
i = 0
while i < len(ins):
    off, op, size, a = ins[i]
    if off in labels: OUT.append('')
    if off in labels: OUT.append('--- 标签 %d ---' % off)
    nm = NAMES.get(op, 'op%02X' % op)
    if op == 0x23: stack.append(a); OUT.append('  %5d  push8            %d' % (off, a))
    elif op == 0x22: stack.append(a); OUT.append('  %5d  push16           %d' % (off, a))
    elif op == 0x17: stack.append(a); OUT.append('  %5d  push             %d' % (off, a))
    elif op == 0x21:
        idn = a
        n = ARGS.get(idn, 0)
        args = stack[-n:] if n else []
        if n: stack = stack[:-n]
        if idn in (0x021,0x022,0x023,0x024):
            idx = args[0] if args else -1
            OUT.append('  %5d  ▶ 台词[%d] "%s"' % (off, idx, strs[idx] if 0 <= idx < len(strs) else '?'))
        elif idn == 0x02C:
            OUT.append('  %5d  ▶ 说话者 = %s (id %d)' % (off, '', args[0] if args else -1))
        elif idn == 0x02F:
            p = args[0] if args else -1
            OUT.append('  %5d  ▶ 立绘 = %d  %s' % (off, p, strs[p] if 0 <= p < len(strs) else ''))
        elif idn == 0x01F: OUT.append('  %5d  ▶ 对话框打开' % off)
        elif idn == 0x020: OUT.append('  %5d  ▶ 对话框关闭' % off)
        elif idn == 0x036: OUT.append('  %5d  ▶ 等待 %d' % (off, args[0] if args else -1))
        elif 0x026 <= idn <= 0x02B:
            OUT.append('  %5d  ★ 选择肢（%d 项）' % (off, len(args)-1))
            for j, o in enumerate(args[1:]):
                OUT.append('           %d) %s' % (j+1, strs[o] if 0 <= o < len(strs) else '?'))
        elif idn == 0x016:
            OUT.append('  %5d  ★ 地图切换 %s' % (off, args))
        elif idn == 0x002:
            OUT.append('  %5d  ▶ 设置角色位置 %s' % (off, args))
        elif idn == 0x00D:
            OUT.append('  %5d  ▶ 设置动画 %s' % (off, args))
        else:
            OUT.append('  %5d  %s(%s)' % (off, nm, ','.join(str(x) for x in args)))
    elif op in (0x18,0x19,0x1A,0x1B,0x1C,0x1D,0x1E):
        OUT.append('  %5d  %s → %d' % (off, nm, a))
    elif op == 0x12: OUT.append('  %5d  cmp' % off)
    else: OUT.append('  %5d  %s %s' % (off, nm, '' if a is None else a))
    i += 1
open('D:/Gba/analysis/event750_template.txt','w',encoding='utf-8').write('\n'.join(OUT))
print('written', len(OUT), 'lines')
