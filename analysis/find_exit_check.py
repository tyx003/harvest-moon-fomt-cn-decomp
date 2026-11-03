
rom=open('D:/Gba/HMCN.gba','rb').read()
def hw(o): return rom[o]|(rom[o+1]<<8)
hits=[]
for i in range(0,0x0E7A40,2):
    for r in range(8):
        a=hw(i); b=hw(i+2)
        if a==(0x0400|(r<<3)|r) and b==(0x0C00|(r<<3)|r):
            # 后面 8 条指令里找 cmp r?, #2
            for k in range(4,20,2):
                w=hw(i+k)
                if (w&0xFF00)==0x2800 and (w&0xFF)==2:
                    hits.append((0x08000000+i,r))
                    break
print('lsls#16+lsrs#16 后跟 cmp #2: %d 处' % len(hits))
for a,r in hits: print('   0x%08X  (r%d)' % (a,r))
