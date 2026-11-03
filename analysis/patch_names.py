import re
p='D:/Gba/analysis/gen_villager_sched.py'
t=open(p,encoding='utf-8').read()
t=t.replace("MAPNAME={5:'穿门过场',12:'教堂',16:'帕布利家(养鸡场)',19:'玫瑰广场',21:'海滨',15:'?泉水/工作地'}",
            "MAPNAME={5:'穿门过场',12:'教堂',14:'艾莲的家',15:'杂货屋',16:'帕布利家(养鸡场)',19:'玫瑰广场',20:'医院',21:'海滨'}")
t=t.replace("NAME={16:'帕布利 (Popuri)  [用户确认]'}",
            "NAME={16:'帕布利 (Popuri)  [用户确认]', 19:'医生 (Doctor)  [推测]', 20:'爱丽 (Elli)  [用户确认]'}")
open(p,'w',encoding='utf-8').write(t)
print('更新完成')
p2='D:/Gba/analysis/gen_index.py'
t2=open(p2,encoding='utf-8').read()
t2=t2.replace("MAP={5:'过',12:'教堂',15:'?',16:'帕布利家',19:'广场',21:'海滨',10:'医院?',11:'医院?',7:'城镇'}",
                "MAP={5:'过场',12:'教堂',14:'艾莲家',15:'杂货屋',16:'帕布利家',19:'广场',20:'医院',21:'海滨',10:'?',11:'?',7:'城镇'}")
t2=t2.replace("    nm = '帕布利' if idx==16 else ''",
                "    nm = {16:'帕布利',19:'医生?',20:'爱丽'}.get(idx,'')")
open(p2,'w',encoding='utf-8').write(t2)
print('索引脚本更新完成')