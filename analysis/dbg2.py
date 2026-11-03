
rom=open('D:/Gba/HMCN.gba','rb').read()
print('len', len(rom))
print('0x3FE0:', rom[0x3FE0:0x3FF0].hex())
print('0x3FD0:', rom[0x3FD0:0x3FE0].hex())
