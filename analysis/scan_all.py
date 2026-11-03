import struct, json, collections
rom = open('D:/Gba/HMCN.gba','rb').read()
CODE_END = 0x0E7A40
def blt(off):
    h1=rom[off]|(rom[off+1]<<8); h2=rom[off+2]|(rom[off+3]<<8)
    if (h1&0xF800)!=0xF000 or (h2&0xD000)!=0xD000: return None
    S=(h1>>10)&1; i10=h1&0x3FF; J1=(h2>>13)&1; J2=(h2>>11)&1; i11=h2&0x7FF
    I1=1-(J1^S); I2=1-(J2^S)
    imm=(S<<24)|(I1<<23)|(I2<<22)|(i10<<12)|(i11<<1)
    if S: imm-=1<<25
    return (0x08000000+off+4+imm)&0xFFFFFFFF
# 1) BL 目标
bl_targets = collections.Counter()
for i in range(0, CODE_END-4, 2):
    t = blt(i)
    if t and 0x08000000 <= t < 0x08000000+CODE_END:
        bl_targets[t] += 1
print('BL 目标（函数入口候选）: %d' % len(bl_targets))
# 2) push {..,lr} 序言
push_starts = set()
for i in range(0, CODE_END-4, 2):
    h = rom[i]|(rom[i+1]<<8)
    if h == 0xB500 or (0xB500 <= h <= 0xB5FF) or (0xB440 <= h <= 0xB4FF):
        push_starts.add(0x08000000+i)
print('push 序言候选: %d' % len(push_starts))
# 3) 字面量池里指向代码的指针
ptr_targets = collections.Counter()
for i in range(0, CODE_END-4, 4):
    v = struct.unpack_from('<I', rom, i)[0]
    if 0x08000000 <= v < 0x08000000+CODE_END and (v & 1) == 0:
        ptr_targets[v] += 1
print('代码指针目标: %d' % len(ptr_targets))
# 合并
cand = set(bl_targets) | push_starts | set(ptr_targets)
cand = {c for c in cand if 0x08000000 <= c < 0x08000000+CODE_END}
print('合并后候选入口: %d' % len(cand))
print('其中 BL 命中: %d, push 命中: %d, 指针命中: %d' % (
    len(cand & set(bl_targets)), len(cand & push_starts), len(cand & set(ptr_targets))))
json.dump({'bl': len(bl_targets), 'push': len(push_starts), 'ptr': len(ptr_targets), 'cand': len(cand)}, open('D:/Gba/analysis/_stats.json','w'))