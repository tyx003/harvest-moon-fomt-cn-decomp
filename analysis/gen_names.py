
import json
n=json.load(open('D:/Gba/analysis/map_names.json',encoding='utf-8'))
L=['id\t名称']
for i in range(66):
    L.append('%d\t%s' % (i,n.get(str(i),'?')))
open('D:/Gba/analysis/map_names.txt','w',encoding='utf-8').write(chr(10).join(L))
print('写出 %d 个名字' % len(n))
for i in (18,22,25,29,31,52,55,56,57,60,61):
    print('  %2d %s' % (i,n[str(i)]))
