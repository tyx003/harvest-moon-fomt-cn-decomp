
rom=open('D:/Gba/HMCN.gba','rb').read()
def hw(o): return rom[o]|(rom[o+1]<<8)
hits=[]
for i in range(0,0x0E7A40,2):
    for r in range(8):
        if hw(i)==(0x2000|(r<<8)|0xDA) and hw(i+2)==(0x0000|(r<<3)|r):
            hits.append((0x08000000+i,r))
print('movs r?,0xDA + lsls r?,1  (即 0x1B4 = VM sp 偏移) 共 %d 处:' % len(hits))
for a,r in hits: print('   0x%08X  (r%d)' % (a,r))
