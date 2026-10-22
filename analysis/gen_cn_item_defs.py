"""从 CN ROM 的 item 信息表生成 CN 版 .def 文件（只替换字符串，保留 tag/数值）。"""
import struct, os, re, shutil

USA = r'D:\Gba\ref\fomt\baserom.gba'
CN  = r'D:\Gba\HMCN.gba'
SRCDIR = r'D:\Gba\ref\fomt\data\item'
OUTDIR = r'D:\Gba\recon\fomt_cn\defs\data\item'

u = open(USA, 'rb').read()
c = open(CN, 'rb').read()

TAB = {
    'tool':    (0x080EAB0C, 0x080E9EEC, 12, 0, 8),
    'food':    (0x080EDCD8, 0x080ED3D8, 16, 0, 12),
    'article': (0x080EFED4, 0x080EF738, 12, 0, 8),
}

def read_cstr(img, addr):
    if addr == 0:
        return None
    off = addr - 0x08000000
    end = img.index(b'\x00', off)
    return img[off:end]

def esc(b):
    out = []
    for x in b:
        if x == 0x22: out.append('\\"')
        elif x == 0x5C: out.append('\\\\')
        elif x == 0x3F: out.append('\\?')
        elif 0x20 <= x < 0x7F: out.append(chr(x))
        else: out.append('\\%03o' % x)
    return '"' + ''.join(out) + '"'

def split_args(s):
    args, cur, q, esc_ = [], '', False, False
    for ch in s:
        if esc_: cur += ch; esc_ = False; continue
        if ch == '\\': cur += ch; esc_ = True; continue
        if ch == '"': q = not q; cur += ch; continue
        if ch == ',' and not q: args.append(cur.strip()); cur = ''; continue
        cur += ch
    args.append(cur.strip())
    return args

os.makedirs(OUTDIR, exist_ok=True)
LINE = re.compile(r'^/\*\s*([0-9A-Fa-f]+)\s*\*/\s*o\((.*)\)\s*$')

for name, (usa_base, cn_base, stride, name_off, desc_off) in TAB.items():
    path = os.path.join(SRCDIR, name + '.def')
    lines = open(path, encoding='utf-8', errors='surrogateescape').read().splitlines()
    out = []
    for line in lines:
        m = LINE.match(line)
        if not m:
            out.append(line); continue
        idx = int(m.group(1), 16)
        args = split_args(m.group(2))
        # 取 CN 的 name/desc
        e = cn_base - 0x08000000 + idx * stride
        nptr = struct.unpack_from('<I', c, e + name_off)[0]
        dptr = struct.unpack_from('<I', c, e + desc_off)[0]
        cn_name = read_cstr(c, nptr)
        cn_desc = read_cstr(c, dptr)
        # 替换字符串参数（按出现顺序）
        strings = [cn_name, cn_desc]
        si = 0
        for i, a in enumerate(args):
            if a.startswith('"') and si < 2:
                s = strings[si]; si += 1
                if s is None:
                    args[i] = 'nullptr'
                else:
                    args[i] = esc(s)
        out.append('/* %02X */ o( %s )' % (idx, ', '.join(args)))
    open(os.path.join(OUTDIR, name + '.def'), 'w', encoding='utf-8', newline='\n').write('\n'.join(out) + '\n')
    print('wrote', name, len([l for l in out if LINE.match(l)]))

# product.def 无字符串，直接复制
shutil.copyfile(os.path.join(SRCDIR, 'product.def'), os.path.join(OUTDIR, 'product.def'))
print('copied product.def')
