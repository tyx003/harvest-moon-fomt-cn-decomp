
import sys, struct
sys.path.insert(0,'D:/Gba/ref/fomt/tools/scripts')
import decompress
d=open('D:/Gba/mGBA-0.10.3-win64/BG Pal hospital.pal','rb').read()
dump=[]
for i in range(256):
    o=0x18+i*4
    r,g,b=d[o],d[o+1],d[o+2]
    dump.append(((r>>3)&0x1F)|(((g>>3)&0x1F)<<5)|(((b>>3)&0x1F)<<10))
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
T=0x08105A24
o=T+29*0x28
p=u32(o+1*4)
dd,_,_=decompress.unpack(rom,p & 0x1FFFFFF)
rompal=[struct.unpack_from('<H',dd,j*2)[0] for j in range(240)]
print('寻找最佳对齐 (ROM[j] vs dump[j+s]):')
best=[]
for s in range(0,40):
    match=0; total=0
    for j in range(240):
        k=j+s
        if k>=256: break
        if rompal[j]==dump[k] or rompal[j]==0:
            match+=1
        total+=1
    if total: best.append((match/total,s,match,total))
best.sort(reverse=True)
for r,s,m,t in best[:6]:
    print('  偏移 +%2d : %d/%d = %.1f%%' % (s,m,t,r*100))
print()
print('偏移 0 前 32 项对比:')
print('  ROM :', [hex(x) for x in rompal[:16]])
print('  dump:', [hex(x) for x in dump[:16]])
print('偏移 16 对比:')
print('  ROM :', [hex(x) for x in rompal[:16]])
print('  dump:', [hex(x) for x in dump[16:32]])
