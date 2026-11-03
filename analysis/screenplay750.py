import struct
rom = open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB = 0x080F8230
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
            i += 2; out.append(' / '); continue
        if b in (0x0D, 0x0A): i += 1; continue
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
ARGS = {0x002:4,0x003:1,0x004:1,0x005:2,0x006:1,0x00A:3,0x00C:1,0x00D:2,0x00F:1,0x010:2,0x011:3,0x014:1,0x016:3,0x01F:0,0x020:0,0x021:1,0x022:1,0x023:1,0x024:1,0x02C:1,0x02F:1,0x036:1,0x037:1,0x03D:1,0x03F:2,0x026:6,0x027:3,0x028:4,0x029:5,0x02A:6,0x02B:7}
ENT = {0:'主角',1:'莉莉亚',2:'里克',3:'波普莉',4:'巴利',5:'梅',6:'赛巴拉',7:'格雷',8:'杜克',9:'玛娜',10:'巴吉尔',11:'安娜',12:'玛丽',13:'托马斯',14:'哈里斯',15:'艾莲(奶奶)',16:'优',17:'杰夫',18:'莎夏',19:'卡莲',20:'医生',21:'艾莉'}
ins = []
i = 0
while i < len(ops):
    op = ops[i] & 0x7F
    size = SZ.get(op, 1)
    a = None
    if op in (0x13,0x14,0x17,0x24,0x21): a = struct.unpack_from('<I', ops, i+1)[0]
    elif op == 0x22: a = struct.unpack_from('<H', ops, i+1)[0]
    elif op == 0x23: a = ops[i+1]
    elif 0x18 <= op <= 0x1E: a = struct.unpack_from('<I', ops, i+1)[0]
    ins.append((i, op, size, a)); i += size
OUT = []
OUT.append('# 事件脚本 #750 —— 「优来串门 / 看漫画」')
OUT.append('')
OUT.append('> 编辑器渲染用例。数据来源 ROM `0x08595ABC`（CODE 2816B / JUMP 32B / STR 926B）')
OUT.append('')
OUT.append('## 台词表')
OUT.append('')
OUT.append('| # | 文本 |')
OUT.append('|---:|---|')
for k, s in enumerate(strs): OUT.append('| %d | %s |' % (k, s.replace(chr(10),'<br>')))
OUT.append('')
OUT.append('## 演出流程')
OUT.append('')
stack = []
spk = None
por = None
for (off, op, size, a) in ins:
    if op in (0x23,0x22,0x17): stack.append(a)
    elif op == 0x21:
        idn = a; n = ARGS.get(idn, 0)
        args = stack[-n:] if n else []
        if n: stack = stack[:-n]
        if idn in (0x021,0x022,0x023,0x024):
            idx = args[0] if args else -1
            OUT.append('%s（立绘 %s）：%s' % (ENT.get(spk,'?'), por, strs[idx] if 0 <= idx < len(strs) else '?'))
        elif idn == 0x02C: spk = args[0] if args else None
        elif idn == 0x02F: por = args[0] if args else None
        elif 0x026 <= idn <= 0x02B:
            for j, o in enumerate(args[1:]): OUT.append('选择 ->%s' % (strs[o] if 0 <= o < len(strs) else '?'))
        elif idn == 0x016:
            OUT.append('（地图切换 %s）' % (args,))
        elif idn == 0x002 and args and args[0] != 0:
            OUT.append('（%s 出现在 (%d,%d) 朝 %d）' % (ENT.get(args[0],args[0]), args[1], args[2], args[3]))
OUT.append('## 用到的操作码')
OUT.append('')
use = {}
for (off, op, size, a) in ins:
    if op == 0x21: use[a] = use.get(a,0)+1
OUT.append('| call id | 次数 |')
OUT.append('|---|---:|')
for k, v in sorted(use.items(), key=lambda x:-x[1]): OUT.append('| 0x%03X | %d |' % (k, v))
open('D:/Gba/analysis/event750_screenplay.md','w',encoding='utf-8').write(chr(10).join(OUT))
print('written', len(OUT))