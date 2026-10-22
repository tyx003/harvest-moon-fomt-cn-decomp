p = r'D:\Gba\recon\HANDOFF.md'
s = open(p, encoding='utf-8').read()
i = s.index('### B. 链接失败（11 个）')
j = s.index('### C. 已确认的两类真差异')
s = s[:i] + s[j:]
open(p, 'w', encoding='utf-8', newline='\n').write(s)
print('cut', j - i)
