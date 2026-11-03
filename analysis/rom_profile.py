import math, collections
d = open('D:/Gba/HMCN.gba','rb').read()
B = 0x10000
rows = []
for base in range(0, len(d), B):
    chunk = d[base:base+B]
    n = len(chunk)
    if n == 0: continue
    c = collections.Counter(chunk)
    ent = -sum((v/n) * math.log2(v/n) for v in c.values())
    zero = c.get(0, 0) / n
    rows.append((base, ent, zero, c.get(0xFF, 0)/n))
print('区域           熵    零字节  0xFF   判读')
for base, ent, zero, ff in rows:
    tag = ''
    if ff > 0.9: tag = '填充'
    elif ent > 7.8: tag = '高熵(音乐/压缩?)'
    elif zero > 0.35: tag = '零多(图形/表?)'
    elif ent < 6.0: tag = '低熵(数据表)'
    print('0x%06X   %5.2f  %5.1f%%  %5.1f%%  %s' % (base, ent, zero*100, ff*100, tag))