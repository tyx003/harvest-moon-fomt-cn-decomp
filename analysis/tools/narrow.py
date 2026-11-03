b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
for o in range(0x9000,0x12000,0x40):
    key=r[o:o+64]
    p=b.find(key, o-0x2000, o+0x2000+64)
    sh = None if p<0 else p-o
    print(f"0x{o:06X} shift={sh}")
