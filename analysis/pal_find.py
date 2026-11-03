
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
d=open('D:/Gba/mGBA-0.10.3-win64/BG Pal hospital.pal','rb').read()
cols=[]
for i in range(256):
    o=0x18+i*4
    r,g,b=d[o],d[o+1],d[o+2]
    cols.append(((r>>3)&0x1F)|(((g>>3)&0x1F)<<5)|(((b>>3)&0x1F)<<10))
# 取非零色构建指纹
nz=[i for i,c in enumerate(cols) if c]
print('非零色索引: %s' % nz[:40])
print('非零色数量: %d / 256' % len(nz))
rom=open('D:/Gba/HMCN.gba','rb').read()
# 在 ROM 里搜这些关键色的组合
key=cols[2]
pat=struct.pack('<H',key)
hits=[]; i=0
while True:
    i=rom.find(pat,i)
    if i<0: break
    if i%2==0: hits.append(0x08000000+i)
    i+=1
print('颜色 0x%04X 在 ROM 中出现 %d 次（偶数地址）' % (key,len(hits)))
print([hex(x) for x in hits[:20]])
