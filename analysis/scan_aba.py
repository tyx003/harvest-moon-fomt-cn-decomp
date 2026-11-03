import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def valid(p): return 0x08000000 <= p < 0x08000000+len(rom)
def hm(t):
    m=360+t; return '%02d:%02d'%(m//60,m%60)
# 全 ROM 扫描 Schedule 结构 {u16 cnt; u16 pad; u32 entries}
found=[]
for a in range(0x080E7A40, 0x084E0CE0, 4):
    cnt=u16(a); p=u32(a+4)
    if not (3<=cnt<=12): continue
    if not valid(p) or p<0x080E0000: continue
    ok=0; maps=[]
    for e in range(cnt):
        ep=p+e*8
        if not valid(ep+8): break
        t=u16(ep); pp=u32(ep+4)
        if not valid(pp): break
        m=u16(pp+10)&0x3FF
        if m>600: break
        maps.append((t,m)); ok+=1
    if ok==cnt and len(maps)==cnt:
        found.append((a,cnt,maps))
print('扫描到 Schedule 结构: %d 个' % len(found))
print()
print('找「A→B→C→B→A」模式（中间地图重复）:')
for a,cnt,maps in found:
    seq=[m for _,m in maps]
    for i in range(len(seq)-2):
        if seq[i]==seq[i+2] and seq[i]!=seq[i+1] and len(seq)>=4:
            print('  0x%08X: %s' % (a,' '.join('%s:m%d'%(hm(t),m) for t,m in maps)))
            break