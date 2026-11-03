
rom=open('D:/Gba/HMCN.gba','rb').read()
def hw(o): return rom[o]|(rom[o+1]<<8)
hits_str=[]; hits_ldr=[]
for i in range(0,0x0E7A40,2):
    a=hw(i); b=hw(i+2)
    # str rX,[rY,#0x1B4]  T3: hw1=0xF8C0|Rn, hw2=(Rt<<12)|0x1B4
    if (a&0xFFF0)==0xF8C0 and (b&0x0FFF)==0x01B4:
        hits_str.append((0x08000000+i,a&0xF,b>>12))
    # ldr rX,[rY,#0x1B4]  T3: hw1=0xF8D0|Rn, hw2=(Rt<<12)|0x1B4
    if (a&0xFFF0)==0xF8D0 and (b&0x0FFF)==0x01B4:
        hits_ldr.append((0x08000000+i,a&0xF,b>>12))
print('str [rY+0x1B4] 共 %d 处:' % len(hits_str))
for a,rn,rt in hits_str: print('   0x%08X  str r%d,[r%d,#0x1B4]' % (a,rt,rn))
print()
print('ldr [rY+0x1B4] 共 %d 处:' % len(hits_ldr))
for a,rn,rt in hits_ldr: print('   0x%08X  ldr r%d,[r%d,#0x1B4]' % (a,rt,rn))
