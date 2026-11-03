
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
def u16(a): return struct.unpack_from('<H',rom,a-0x08000000)[0]
T=0x08105A24; TB=0x0803A6B0
NAMES={0:'牧场',1:'牧场(冬)',2:'广场',3:'广场(冬)',4:'北矿石镇',5:'北矿石镇(冬)',6:'南矿石镇',7:'南矿石镇(冬)',8:'海滩',9:'海滩(冬)',10:'矮人森林',11:'矮人森林(冬)',12:'后山',13:'后山(冬)',14:'后山左侧',15:'后山左侧(冬)',16:'山顶',17:'山顶(冬)',18:'医院',19:'医院病房',20:'?',21:'?',22:'酒馆',23:'?',24:'?',25:'杂货屋',26:'?',27:'?',28:'?',29:'诊所',30:'?',31:'教堂'}"
hs=sorted(set(u32(TB+m*4) for m in range(52)))
def nxt(a):
    for b in hs:
        if b>a: return b
    return 0x0803A8C0
def rets(m):
    h=u32(TB+m*4); e=nxt(h); out=[]; i=h-0x08000000
    while i<e-0x08000000:
        w=rom[i]|(rom[i+1]<<8)
        if (w&0xF800)==0x2000: out.append(w&0xFF)
        i+=2
    return out
def exits(m):
    o=T+m*0x28
    w=u16(o+0x20); h=u16(o+0x22)
    td=u32(o+0x18); tm=u32(o+0x1C)
    mp=rom[tm-0x08000000:tm-0x08000000+w*h]
    res=[]
    def at(x,y):
        idx=mp[y*w+x]; return u32(td+idx*4)
    for name,cells in (('上',[(x,0) for x in range(w)]),('下',[(x,h-1) for x in range(w)]),
                       ('左',[(0,y) for y in range(h)]),('右',[(w-1,y) for y in range(h)])):
        cur=None
        for (x,y) in cells:
            a=at(x,y); lo=a&0xFFFF; hi=a>>16
            kind=('E%04X'%lo) if (hi==0 and lo not in (0,1,2)) else None
            k=(x if y in (0,h-1) else y)
            if cur and cur[0]==kind: cur=(kind,cur[1],k)
            else:
                if cur and cur[0]: res.append((name,cur[1],cur[2],cur[0]))
                cur=(kind,k,k)
        if cur and cur[0]: res.append((name,cur[1],cur[2],cur[0]))
    return res
L=[]
L.append('='*70)
L.append(' Harvest Moon FOMT (CN)  户外地图跳转关系')
L.append('='*70)
L.append('')
L.append('跳转由「源地图号 → 处理函数」决定，见 0x0803A6B0')
L.append('')
for season,rng in (('夏季',range(0,18,2)),('冬季',range(1,18,2))):
    L.append('-'*70)
    L.append(' 【%s】' % season)
    L.append('-'*70)
    for m in rng:
        o=T+m*0x28
        w=u16(o+0x20); h=u16(o+0x22)
        if not (4<=w<=400): continue
        r=rets(m)
        tgt=' / '.join('%d %s' % (x,NAMES.get(x,'?')) for x in r) if r else '?'
        L.append('  map %2d  %-12s (%dx%d)' % (m,NAMES.get(m,'?'),w,h))
        L.append('      → 跳转: %s' % tgt)
        ex=exits(m)
        if ex:
            L.append('      出口格: %s' % '  '.join('%s%d-%d(%s)'%(n,a,b,i) for n,a,b,i in ex))
        L.append('')
open('D:/Gba/analysis/map_links.txt','w',encoding='utf-8').write(chr(10).join(L))
print('写出 %d 行' % len(L))
print(chr(10).join(L[:40]))
