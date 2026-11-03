import re, subprocess, bisect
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
shift=0; changes=[]
prev=shift
for a,sz,name in syms:
    off=a-0x08000000
    key=b[off:off+32]
    exp=off+shift
    found=None
    for w in (0x40,0x200,0x1000):
        p=r.find(key, max(0,exp-w), exp+w+32)
        if p>=0: found=p; break
    if found is None:
        changes.append((off,name,'NOMATCH',None)); continue
    ns=found-off
    if ns!=shift:
        changes.append((off,name,shift,ns)); shift=ns
print('symbols',len(syms),'changes',len(changes))
for c in changes[:60]:
    print(f"0x{c[0]:06X} {c[1]:45s} {c[2]} -> {c[3]}")
