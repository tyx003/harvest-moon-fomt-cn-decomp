NAME={0:'Lillia 莉亚',1:'Rick 里克',2:'Popuri 帕布利',3:'Barley 巴吉尔',4:'May 梅',
      5:'Saibara 赛巴拉',6:'Gray 格雷',7:'Duke 达多',8:'Manna 玛娜',9:'Basil 巴吉尔(植物学者)',
      10:'Anna 安娜',11:'Mary 玛丽',12:'Thomas 托马斯',13:'Harris 哈里斯',14:'Ellen 艾莲',
      15:'Stu 斯图',16:'Jeff 杰夫',17:'Sasha 沙夏',18:'Karen 卡莲',19:'Doctor 多特',
      20:'Elli 爱丽',21:'Carter 卡特',22:'Cliff 克里夫',23:'Doug 达格',24:'Ann 安',
      25:'Kai 凯',26:'Gotz 哥茨',27:'Zack 扎克',28:'Won 霍安',29:'Gourmet 美食家',
      30:'HarvestGoddess 女神',31:'Kappa 河童',32:'Van 范',33:'Ruby 露比',34:'?'}
p='D:/Gba/analysis/gen_villager_sched.py'
t=open(p,encoding='utf-8').read()
import re
m=re.search(r'NAME=\{.*?\}', t, re.S)
new='NAME={'+','.join('%d:%r'%(k,v) for k,v in sorted(NAME.items()))+'}',
t=t[:m.start()]+new[0]+t[m.end():]
open(p,'w',encoding='utf-8').write(t)
p2='D:/Gba/analysis/gen_index.py'
t2=open(p2,encoding='utf-8').read()
m2=re.search(r'    nm = \{.*?\}\.get\(idx,\'\'\)', t2, re.S)
t2=t2[:m2.start()]+'    nm = NAME.get(idx,\'\')'+t2[m2.end():]
if 'NAME={' not in t2:
    t2 = 'NAME={'+','.join('%d:%r'%(k,v.split()[0]) for k,v in sorted(NAME.items()))+'}'+chr(10)+t2
open(p2,'w',encoding='utf-8').write(t2)
print('ok')