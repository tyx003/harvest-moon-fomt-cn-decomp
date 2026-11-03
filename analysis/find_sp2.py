
rom=open('D:/Gba/HMCN.gba','rb').read()
def hw(o): return rom[o]|(rom[o+1]<<8)
hits=[]
for i in range(0,0x0E7A40,2):
    a=hw(i); b=hw(i+2)
    # ADDW/SUBW T4: hw1 = 1111 0i0i 0000 Rn  (0xF200/0xF2A0/0xF240..)
    if (a&0xFB00)==0xF200 and (b&0x0FFF)==0x01B4:
        hits.append((0x08000000+i,a&0xF,(b>>8)&0xF))
print('ADDW/SUBW 立即数 0x1B4 共 %d 处:' % len(hits))
for a,rn,rd in hits: print('   0x%08X  r%d = r%d +/- 0x1B4' % (a,rd,rn))
