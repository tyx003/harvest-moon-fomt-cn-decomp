p='D:/Gba/analysis/gen_villager_sched.py'
t=open(p,encoding='utf-8').read()
import re
t=re.sub(r"MAPNAME=\{[^}]*\}", "MAPNAME={0:'湖前',5:'穿门过场',10:'?',11:'?',12:'教堂',14:'艾莲家',15:'杂货屋',16:'养鸡场',19:'医院',20:'医院2F',21:'达多的店',24:'图书馆1F',25:'图书馆2F',29:'不在镇上?'}", t)
open(p,'w',encoding='utf-8').write(t)
p2='D:/Gba/analysis/gen_index.py'
t2=open(p2,encoding='utf-8').read()
t2=re.sub(r"MAP=\{[^}]*\}", "MAP={0:'湖前',5:'过场',12:'教堂',14:'艾莲家',15:'杂货屋',16:'养鸡场',19:'医院',20:'医院2F',21:'达多的店',24:'图书馆1F',25:'图书馆2F',29:'不在镇上?',10:'?',11:'?'}", t2)
open(p2,'w',encoding='utf-8').write(t2)
print('ok')