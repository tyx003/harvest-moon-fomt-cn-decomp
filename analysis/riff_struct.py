
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
ST=0x080F8230
for idx in (758,762,284):
    a=u32(ST+idx*4)
    o=a-0x08000000
    print('=== 脚本 #%d  0x%08X ===' % (idx,a))
    print('  RIFF magic: %s  size=%d' % (rom[o:o+4],u32(a+4)))
    p=o+8
    print('  格式: %s' % rom[p:p+4])
    p+=4
    end=o+8+u32(a+4)
    while p<end-8:
        tag=rom[p:p+4]
        if tag==b'CODE' or tag==b'STR ' or tag==b'JUMP':
            ln=u32(0x08000000+p+4)
            print('  块 %s  len=%d' % (tag,ln))
            if tag!=b'CODE' and ln<64:
                print('     内容: %s' % rom[p+8:p+8+ln].hex())
            p+=8+ln
            if ln%2: p+=1
        else:
            print('  未知标签 %s @0x%08X' % (tag,0x08000000+p))
            break
    print()
