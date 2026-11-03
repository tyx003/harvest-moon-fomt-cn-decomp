
import struct
rom=open('D:/Gba/HMCN.gba','rb').read()
def u32(a): return struct.unpack_from('<I',rom,a-0x08000000)[0]
TB=0x080F8230; TBL=0x77B76C
mapping={}
for line in open('D:/Gba/analysis/glyph_map_ocr.csv',encoding='utf-8-sig'):
    p=line.rstrip(chr(10)).split(',')
    if p and p[0].isdigit() and len(p)>1 and p[1]: mapping[int(p[0])]=p[1]
def u16o(o): return int.from_bytes(rom[o:o+2],'little')
def c2i(hi,lo):
    if 0x81<=hi<=0x9F: k=(hi-0x81)*189+(lo-0x40)
    elif 0xE0<=hi<=0xEA: k=(hi-0xC1)*189+(lo-0x40)
    else: return None
    if not (0<=k<7850): return None
    v=u16o(TBL+k*2); return None if v==0xFFFF else v
def dec_text(d):
    out=[]; i=0
    while i<len(d):
        b=d[i]
        if b==5 and i+1<len(d) and d[i+1]==0: break
        if b==0x0D: out.append('/'); i+=1; continue
        if b==0x0A: i+=1; continue
        if b<0x81:
            if 32<=b<127: out.append(chr(b))
            i+=1; continue
        if i+1>=len(d): break
        idx=c2i(b,d[i+1]); out.append(mapping.get(idx,'?') if idx is not None else '?'); i+=2
    return ''.join(out)
FUNCS={2:'setActorPosition',6:'getActorFacing',0xD:'setActorAnim',0x16:'camera',0x17:'camera2',
 0x19:'playBgm',0x1B:'playSong',0x1C:'stopAllSounds',0x1F:'talkBegin',0x20:'talkBegin2',
 0x21:'talkClose',0x22:'talkDisplay',0x23:'talkDisplay',0x24:'talkDisplay',0x16:'SET_MAP'}
ARITY={0x016:3,0x017:3,0x07C:1}
SIZE={0x13:2,0x14:2,0x17:2,0x18:5,0x19:5,0x1A:5,0x1B:5,0x1C:5,0x1D:5,0x1E:5,0x21:5,0x22:3,0x23:2,0x24:5}
def parts(addr):
    o=addr-0x08000000
    if rom[o:o+4]!=b'RIFF': return None
    size=u32(addr+4); p=o+8; out={}
    if rom[p:p+4]!=b'SCR ': return None
    p+=4
    while p<o+8+size:
        tag=rom[p:p+4]; ln=u32(0x08000000+p+4)
        out[tag]=rom[p+8:p+8+ln]; p+=8+ln
        if ln%2: p+=1
    return out
out=[]
maps=0
for idx in range(1,1329):
    a=u32(TB+idx*4)
    if not (0x08000000<=a<0x08000000+len(rom)): continue
    s=parts(a)
    if not s: continue
    c=s.get(b'CODE'); st=s.get(b'STR ')
    if not c or len(c)<5: continue
    ops=c[4:]
    texts=[]
    if st and len(st)>8:
        t=dec_text(st[8:])
        if t: texts.append(t)
    calls=[]; args=[]; i=0
    while i<len(ops):
        op=ops[i]&0x7F
        if op==0x23: args.append(ops[i+1]); i+=2
        elif op==0x22: args.append(struct.unpack_from('<H',ops,i+1)[0]); i+=3
        elif op==0x21:
            v=struct.unpack_from('<I',ops,i+1)[0]
            n=ARITY.get(v)
            if n is not None: ar=tuple(args[-n:]) if len(args)>=n else tuple(args)
            else: ar=tuple(args[-4:]) if len(args)>4 else tuple(args)
            calls.append((v,ar)); args=[]
            i+=5
        elif 0x18<=op<=0x1E:
            args=[]; i+=5
        else:
            i+=SIZE.get(op,1)
    out.append('#%-5d ev0x%04X  0x%08X' % (idx,idx*2,a))
    for t in texts: out.append('   文本: ' + t)
    for v,ar in calls:
        nm=FUNCS.get(v,'')
        extra=''
        if v==0x16 and ar:
            loc=ar[0]; m=(loc+10) if loc>=10 else loc
            extra='   → 地图 %d' % m; maps+=1
        out.append('   call 0x%03X %-16s %s%s' % (v,nm,ar if ar else '',extra))
    out.append('')
open('D:/Gba/analysis/events_summary.txt','w',encoding='utf-8').write(chr(10).join(out))
print('写出 %d 行, 识别到 %d 处切图' % (len(out),maps))
