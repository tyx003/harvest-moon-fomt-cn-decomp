
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
p=u32(0x08105A24)   # map0 tiles pointer
print('map0 tiles ptr = 0x%08X' % p)
r=decompress.unpack(rom, p & 0x1FFFFFF)
print('unpack 返回 %d 个值: %s' % (len(r), [type(x).__name__ for x in r]))
x=r[0]
print('第一个值长度:', len(x) if hasattr(x,'__len__') else '?')
print('前 16 字节:', x[:16].hex() if hasattr(x,'__len__') else x)
