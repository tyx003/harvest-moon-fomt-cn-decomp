
rom=open('D:/Gba/HMCN.gba','rb').read()
print('0x3FBE0:', rom[0x3FBE0:0x3FBF0].hex())
print('0x3FBE4:', rom[0x3FBE4:0x3FBF4].hex())
print('期望 0x0803FBE0 开头: 2f1c 2437 da24 6400 -> 2f1c2437da246400')
print()
for a in (0x0803FBE0,0x0803FE4):
    off=a-0x08000000
    print('0x%08X -> off 0x%X  字节 %s' % (a,off,rom[off:off+8].hex()))
