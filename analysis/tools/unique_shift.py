import subprocess,bisect
b=open(r'D:\Gba\ref\fomt\fomt.gba','rb').read()
r=open(r'D:\Gba\ref\fomt\baserom.gba','rb').read()
out=subprocess.run([r'C:\ARMGNU\bin\arm-none-eabi-nm.exe','-n','-S',r'D:\Gba\ref\fomt\fomt.elf'],capture_output=True,text=True).stdout
syms=[]
for line in out.splitlines():
    p=line.split()
    if len(p)>=4 and p[2] in ('T','t'):
        try: syms.append((int(p[0],16),int(p[1],16),p[3]))
        except: pass
syms.sort()
pairs=[]
for a,sz,name in syms:
    off=a-0x08000000
    key=b[off:off+32]
    if len(key)<32: continue
    i=r.find(key); j=r.find(key,i+1)
    if i>=0 and j<0:
        pairs.append((off,i,off-i,name))
print('unique anchors',len(pairs))
prev=None
for off,ret,sh,name in pairs:
    if sh!=prev:
        print(f"0x{off:06X} {name:44s} retail=0x{ret:06X} shift={sh}")
        prev=sh
