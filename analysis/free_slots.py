
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230
n=1329
bad=[]
for i in range(n):
    p=u32(TB+i*4)
    if not (0x08000000<=p<0x08000000+len(rom)) or p==0:
        bad.append((i,p))
print('脚本表 %d 项，无效/空项 %d 个' % (n,len(bad)))
for i,p in bad[:20]: print('   [%d] = 0x%08X' % (i,p))
print()
# 指向 0 的有几个
z=[i for i in range(n) if u32(TB+i*4)==0]
print('指向 0 的项: %d 个 %s' % (len(z), z[:10]))
# 表后面还有多少空间
end=TB+n*4
print('表结束 0x%08X' % end)
print('表后 32 字节: %s' % rom[end-0x08000000:end-0x08000000+32].hex())
