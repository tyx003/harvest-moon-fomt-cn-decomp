"""把编译出来的 item .text 里的 .LC 字面量换成 CN ROM 里的绝对地址，丢掉 .rodata。

解析 .s 里的 .LCn 标签内容 -> 在 CN ROM 的 item rodata 里找到同一串字节 -> 得到地址
-> 把 .text 里的 `.word .LCn` 换成 `.word 0xADDR` -> 删掉整个 .rodata。

用法：python fix_item_lc.py <item_cn.s> <HMCN.gba> <rodata_base_hex> <out.s>
"""
import sys, re, struct

ASM, ROM, RODATA_BASE, OUT_S = sys.argv[1:5]
RODATA_BASE = int(RODATA_BASE, 16)
rom = open(ROM, 'rb').read()

def unescape(s):
    out = bytearray(); i = 0
    while i < len(s):
        c = s[i]
        if c != '\\':
            out += c.encode('latin-1'); i += 1; continue
        i += 1
        d = s[i]
        if d == 'n': out.append(10); i += 1
        elif d == 'r': out.append(13); i += 1
        elif d == 't': out.append(9); i += 1
        elif d == '0' and i + 1 < len(s) and s[i+1] in '01234567':
            j = i + 1; v = ''
            while j < len(s) and len(v) < 3 and s[j] in '01234567':
                v += s[j]; j += 1
            out.append(int(v, 8)); i = j
        elif d in '01234567':
            j = i; v = ''
            while j < len(s) and len(v) < 3 and s[j] in '01234567':
                v += s[j]; j += 1
            out.append(int(v, 8)); i = j
        else:
            out.append(ord(d)); i += 1
    return bytes(out)

lines = open(ASM, encoding='utf-8', errors='surrogateescape').read().splitlines()

# --- 第一遍：抽 .LC 内容 ---
contents = {}
cur = None
in_rodata = False
for ln in lines:
    s = ln.strip()
    if s.startswith('.section'):
        in_rodata = '.rodata' in s
        cur = None
        continue
    if s.startswith('.text'):
        in_rodata = False; cur = None; continue
    if not in_rodata: continue
    m = re.match(r'^\.LC(\d+):$', s)
    if m:
        cur = '.LC' + m.group(1); contents[cur] = bytearray(); continue
    if re.match(r'^[A-Za-z_][\w.]*:$', s):     # 其它标签（gToolInfo 等）
        cur = None; continue
    if cur is None: continue
    if s.startswith('.ascii'):
        q = s[s.index('"')+1:s.rindex('"')]
        contents[cur] += unescape(q)
    elif s.startswith('.byte'):
        for v in s[5:].split(','):
            v = v.strip()
            if not v: continue
            contents[cur].append(int(v, 0) & 0xFF)
    elif s.startswith('.word'):
        v = s[5:].strip()
        try:
            val = int(v, 0)
            contents[cur] += struct.pack('<I', val)
        except ValueError:
            contents[cur] += b'\x00\x00\x00\x00'
    elif s.startswith('.align'):
        a = int(s.split()[1].rstrip(','))
        while len(contents[cur]) % (1 << a): contents[cur].append(0)

print('LC count:', len(contents))

# --- 定位到 ROM ---
addr_of = {}
for name, blob in contents.items():
    if not blob: continue
    core = bytes(blob).rstrip(b'\x00') + b'\x00'
    pos = rom.find(core, RODATA_BASE, RODATA_BASE + 0x8000)
    if pos < 0:
        pos = rom.find(bytes(blob)[:max(1, len(blob)-4)], RODATA_BASE, RODATA_BASE + 0x8000)
    if pos < 0:
        print('  !! miss', name, bytes(blob)[:20].hex()); continue
    addr_of[name] = 0x08000000 + pos
print('resolved %d' % len(addr_of))

# --- 第二遍：改写 ---
out = []
in_rodata = False
in_other = False
for ln in lines:
    s = ln.strip()
    if s.startswith('.section'):
        sec = s.split()[1] if len(s.split())>1 else ''
        in_rodata = '.rodata' in sec
        in_other = not in_rodata and '.text' not in sec
        if s.strip().endswith('.text') or sec == '.text':
            out.append('	.text')
        continue
    if s.startswith('.text'):
        in_rodata = False; in_other = False
        out.append(ln); continue
    if in_rodata or in_other: continue
    m = re.match(r'^(\s*\.word\s+)\.LC(\d+)\s*$', ln)
    if m:
        nm = '.LC' + m.group(2)
        if nm in addr_of:
            out.append('%s0x%08X' % (m.group(1), addr_of[nm])); continue
    out.append(ln)

open(OUT_S, 'w', encoding='utf-8', newline='\n').write('\n'.join(out) + '\n')
print('wrote', OUT_S)
