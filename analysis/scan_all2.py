import struct, collections, json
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
bl = collections.Counter()
for i in range(0, CODE_END-4, 2):
    t = blt(i)
    if t and 0x08000000 <= t < 0x08000000+CODE_END: bl[t]+=1
def is_prologue(i):
    h = rom[i]|(rom[i+1]<<8)
    if not (0xB400 <= h <= 0xB5FF): return False
    # 前一条必须是函数结束标志或填充
    if i < 2: return True
    p = rom[i-2]|(rom[i-1]<<8)
    return p in (0x4770, 0x46C0, 0x0000) or (p & 0xFF00) == 0xBD00
pro = set()
for i in range(0, CODE_END-4, 2):
    if is_prologue(i): pro.add(0x08000000+i)
print('BL 目标: %d' % len(bl))
print('有效序言: %d' % len(pro))
entries = sorted(set(bl) | pro)
print('合并入口: %d' % len(entries))
# 覆盖率
total = 0
for k,a in enumerate(entries):
    e = entries[k+1] if k+1 < len(entries) else 0x08000000+CODE_END
    total += e-a
print('覆盖字节: %d / %d (%.1f%%)' % (total, CODE_END, 100.0*total/CODE_END))
# 只被 BL 引用的（最可信）
print('仅 BL 目标: %d' % len(set(bl)-pro))
print('仅序言: %d' % len(pro-set(bl)))
json.dump({'entries':len(entries),'bl':len(bl),'pro':len(pro),'cover':total}, open('D:/Gba/analysis/_stats2.json','w'))