
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def hw(off): 
    return struct.unpack_from('<H',rom,off)[0]
hits=[]
for off in range(0,len(rom)-4,2):
    if hw(off)==0x24DA and hw(off+2)==0x0064:   # movs r4,#0xDA ; lsls r4,r4,#1
        hits.append(off)
print('movs r4,#0xDA + lsls r4,#1 共 %d 处' % len(hits))
for o in hits[:40]:
    print('   0x%08X' % (0x08000000+o))
