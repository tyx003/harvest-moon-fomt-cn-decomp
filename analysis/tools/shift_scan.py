import sys
b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
prev=None
rows=[]
for o in range(0,0x7B0000,0x1000):
    key=r[o:o+128]
    p=b.find(key, max(0,o-0x4000), min(len(b),o+0x4000+128))
    sh = None if p<0 else p-o
    if sh!=prev:
        rows.append((o,sh))
        prev=sh
for o,sh in rows[:60]:
    print(f"0x{o:06X} shift={sh}")
print('...total transitions',len(rows))
