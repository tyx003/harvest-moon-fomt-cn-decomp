
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
ST=0x080F8230
target=0x08520718
for idx in range(1,1329):
    a=u32(ST+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    o=a-0x08000000
    if rom[o:o+4]!=b'RIFF': continue
    size=u32(a+4); p=o+8; end=o+8+size
    if rom[p:p+4]!=b'SCR ': continue
    p+=4
    while p<end-8:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        if tag==b'CODE':
            cs=0x08000000+p+8
            if cs<=target<cs+ln:
                print('找到! 脚本 #%d  RIFF 0x%08X  CODE 0x%08X-0x%08X' % (idx,a,cs,cs+ln))
                print('  target 0x%08X 是 CODE 内偏移 %d' % (target,target-cs))
                print('  CODE 用户偏移 = %d (pc 基准)' % (target-cs+4))
            p+=8+ln
            if ln%2: p+=1
        else:
            break
