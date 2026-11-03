import sys, struct, subprocess, bisect, json

BUILD = r"D:\Gba\ref\fomt\fomt.gba"
RETAIL = r"D:\Gba\ref\fomt\baserom.gba"
ELF = r"D:\Gba\ref\fomt\fomt.elf"

def load(p):
    with open(p,'rb') as f: return f.read()

def nm(path):
    out = subprocess.run([r"C:\ARMGNU\bin\arm-none-eabi-nm.exe","-n","-S",path],capture_output=True,text=True).stdout
    syms=[]
    for line in out.splitlines():
        parts=line.split()
        if len(parts)>=4 and parts[2] in ('T','t','W','w'):
            try: addr=int(parts[0],16); size=int(parts[1],16)
            except: continue
            syms.append((addr,size,parts[3]))
    syms.sort()
    return syms

def main():
    b=load(BUILD); r=load(RETAIL)
    n=min(len(b),len(r))
    ranges=[]; s=None
    for i in range(n):
        if b[i]!=r[i]:
            if s is None: s=i
        else:
            if s is not None: ranges.append((s,i-1)); s=None
    if s is not None: ranges.append((s,n-1))
    syms=nm(ELF)
    starts=[x[0]-0x08000000 for x in syms]
    def lookup(off):
        i=bisect.bisect_right(starts,off)-1
        if i<0: return None
        a,sz,name=syms[i]
        return (name,a-0x08000000,sz,off-(a-0x08000000))
    print("build size",len(b),"retail size",len(r),"ranges",len(ranges))
    for (a,z) in ranges[:80]:
        hit=lookup(a)
        hs=f"{hit[0]}+0x{hit[3]:X} (size 0x{hit[2]:X})" if hit else "?"
        print(f"0x{a:06X}-0x{z:06X} ({z-a+1:5d})  {hs}")

main()
