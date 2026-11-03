
rows=[l.split('\t') for l in open('D:/Gba/analysis/exits_all.tsv',encoding='utf-8').read().split(chr(10))[1:] if l.strip()]
NAMES={0:'牧场',1:'牧场(冬)',2:'广场',3:'广场(冬)',4:'北矿石镇',5:'北矿石镇(冬)',
 6:'南矿石镇',7:'南矿石镇(冬)',8:'海滩',9:'海滩(冬)',10:'矮人森林',11:'矮人森林(冬)',
 12:'后山',13:'后山(冬)',14:'后山左侧',15:'后山左侧(冬)',16:'山顶',17:'山顶(冬)'}
L=['='*78,' Harvest Moon FOMT (CN)  全部出口 → 目标地图','='*78,'',
   '规则: 地形属性低16位 = exit_id,  脚本索引 = exit_id / 4',
   '      脚本 call 0x016(loc, x, y),  目标地图 = 0x0803A638(loc)','',
   '注意: 出口格可以在地图内部，不一定在边界','']
cur=None
for r in rows:
    m,name,eid,idx,loc,tgt,wp,rng,n=r
    m=int(m)
    if m!=cur:
        cur=m
        L.append('')
        L.append('-'*78)
        L.append(' 源地图 %d  %-12s' % (m,NAMES.get(m,'?')))
        L.append('-'*78)
    L.append('   出口 %-8s  %-18s  %2s 格' % (eid,rng,n))
    L.append('       脚本 #%-4s  loc=%-3s  →  %s' % (idx,loc,tgt))
    L.append('       落点 %s' % wp)
open('D:/Gba/analysis/exits_all.txt','w',encoding='utf-8').write(chr(10).join(L))
print('行数 %d' % len(L))
print(chr(10).join(L[:40]))
