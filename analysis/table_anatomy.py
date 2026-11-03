import struct, collections
rom = open('D:/Gba/HMCN.gba','rb').read()
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
B0=0x082B3AE4; B1=0x082B3DC8; BASE=0x08311884; N=184
print('=== block0 (0x082B3AE4, 4B x 184) ===')
lo=collections.Counter(); hi=[]
for i in range(N):
    a=B0+i*4
    l=u16(a); h=u16(a+2)
    lo[l]+=1; hi.append(h)
print('  lo 取值分布:', dict(lo))
print('  hi 是否等于索引:', all(hi[i]==i for i in range(N)), ' 前8:', hi[:8])
print()
print('=== block1 未用字段统计 (184 条) ===')
f0=collections.Counter(); f8=collections.Counter(); fC=collections.Counter()
for i in range(N):
    a=B1+i*16
    f0[u16(a+0)]+=1
    f8[u16(a+8)]+=1
    fC[u32(a+12)]+=1
print('  +0 取值分布 (前10):', f0.most_common(10))
print('  +8 取值分布 (前10):', f8.most_common(10))
print('  +C u32 取值分布 (前5):', fC.most_common(5))
print()
print('=== base 区 (0x08311884, count6=184) 前 16 个 u32 ===')
for i in range(16):
    v=u32(BASE+i*4)
    note=''
    if 0x08000000<=v<0x08800000: note='  <- ROM指针'
    print('  [%3d] 0x%08X%s' % (i,v,note))
print()
print('=== block5 (0x08311880, count=0) 附近 ===')
for a in range(0x08311870,0x08311894,4):
    print('  0x%08X: %08X' % (a,u32(a)))