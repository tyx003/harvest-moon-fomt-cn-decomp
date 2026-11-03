
rom=open('D:/Gba/HMCN.gba','rb').read()
def hw(o): return rom[o]|(rom[o+1]<<8)
o=0x0803FE4-0x08000000
print('0x0803FE4 处半字: 0x%04X  下一: 0x%04X' % (hw(o),hw(o+2)))
print('期望: movs r4,#0xDA = 0x%04X ; lsls r4,r4,#1 = 0x%04X' % (0x2000|(4<<8)|0xDA, 0x0040|(4<<3)|4))
# 放宽搜索
hits=[]
for i in range(0,0x0E7A40,2):
    if hw(i)==0x24DA:
        hits.append((0x08000000+i,hex(hw(i+2))))
print('movs r4,#0xDA 共 %d 处: %s' % (len(hits),hits[:10]))
