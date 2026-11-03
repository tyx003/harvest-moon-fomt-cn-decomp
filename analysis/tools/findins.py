b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
L=4096
good=[]
for o in range(0,0x7B0000,L//4):
    if b[o+124:o+124+L]==r[o:o+L]:
        good.append(o)
print('candidates count',len(good))
print('first few',[hex(x) for x in good[:10]])
