import re
MAPS = "MAPNAME={0:'母亲山',1:'海滨',2:'农场',3:'森林',4:'教堂后',5:'北矿石镇(过场)',6:'玫瑰广场',7:'南矿石镇',8:'母亲山顶',12:'教堂',14:'艾莲家',15:'杂货屋(商店内部)',16:'杂货屋楼上(杰夫家)',19:'医院',20:'医院2F',21:'达多的店',24:'图书馆1F',25:'图书馆2F',29:'?(0x1D=玩家家)'}"
for p in ('D:/Gba/analysis/gen_villager_sched.py','D:/Gba/analysis/gen_index.py'):
    t=open(p,encoding='utf-8').read()
    if 'MAPNAME' in t:
        t=re.sub(r'MAPNAME=\{[^}]*\}', MAPS, t)
    else:
        t=re.sub(r'MAP=\{[^}]*\}', MAPS.replace('MAPNAME=','MAP='), t)
    open(p,'w',encoding='utf-8').write(t)
print('ok')