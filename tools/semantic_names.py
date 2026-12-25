"""HMcn function catalogue and reversible C/C++ names. Python 3.10+, no pip packages."""
import argparse
import bisect
import collections
import csv
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
CN = ROOT / 'recon/fomt_cn'
CSV = ROOT / 'functions_semantic.csv'
STATE = CN / '.semantic-state.json'
END = 0x080E4E0C
FIELDS = 'address current_name semantic_name category confidence enabled source evidence aliases'.split()
# Half-open address bands are navigation hints, not proof of class membership.
BANDS = [
    (0x08000000,'System'), (0x08000914,'IntroScene'), (0x080037A8,'DiaryMenu'), (0x08004C60,'EntryName'),
    (0x08007130,'TilePaletteManager'), (0x0800844C,'SceneContext'), (0x08008B04,'SoundManager'), (0x08008E30,'DmaTransfer'), (0x08009134,'InputManager'), (0x08009308,'ScreenFade'), (0x08009574,'TaskListGuard'), (0x080096B8,'DisplayBuffer'), (0x0800974C,'OamBuffer'), (0x080098B4,'IntrusiveTaskList'), (0x08009A50,'Farm'), (0x0800DB0C,'Item'),
    (0x0800E334,'Farmer'), (0x0800EFCC,'Rucksack'), (0x0800FF6C,'Item'),
    (0x0801002C,'GameScene'), (0x08010328,'ScriptField'), (0x0801F85C,'Entity'),
    (0x08031E70,'ActorEntity'), (0x08034A80,'NpcEntity'), (0x08035114,'EntityAI'),
    (0x0803A52C,'EntitySupport'), (0x0803D698,'NpcState'), (0x0803EB08,'ScriptVM'),
    (0x0803F578,'ScriptUI'), (0x08050C24,'UI'), (0x0809AB10,'AnimalNpc'),
    (0x0809E23C,'World'), (0x080D0558,'Font'), (0x080D0674,'Runtime'),
    (0x080D0D4C,'M4A'), (0x080D2F00,'BIOS'), (0x080D2F30,'Memory'),
    (0x080D30C4,'CallVia'), (0x080D3100,'LibC'), (0x080D3378,'Runtime'),
]
MODULES = 'farm field shipping_bin tool_chest fridge shelf record_player farm_house coop barn item farmer held_item rucksack_item rucksack actor animal pet livestock barn_animal dog horse chicken cow sheep npc bachelorette harvest_sprite'.split()
KNOWN = {
    0x0800018C:'system_agbmain', 0x08000914:'IntroScene_Construct',
    0x08000E1C:'IntroScene_Load', 0x080035E0:'IntroScene_DrawPart',
    0x08004C80:'NewGame_CreateProfile', 0x0800717C:'Hardware_AddRef',
    0x0800A7B8:'FieldPlot_DayUpdate', 0x0800D888:'Barn_AttemptBirth',
    0x0800FA40:'Rucksack_Upgrade', 0x08034C94:'NpcEntity_UpdateSchedule',
    0x08036694:'EntityAI_SelectAnimation', 0x08036CFC:'EntityAI_TickIdleAnimation',
    0x08039ED8:'EntityAI_SelectColorCoordinate', 0x080A40D0:'World_GetMapHeader',
    0x080D0558:'Font_GetGlyphIndexOffset', 0x080D05AC:'Font_CopyGlyph',
    0x080D2F30:'Memory_CopyBytes',
}
ADDR = re.compile(r'(?:func|sub|fun)_08[0-9A-Fa-f]{6}')
IDENT = re.compile(r'[A-Za-z][A-Za-z0-9_]*')
# Ignore comments, quoted literals (notably asm labels), and #include paths.
TOK = re.compile(rb'//(?:\\\r?\n|[^\n])*|/\*.*?\*/|^\s*\#\s*include\s*<[^>\n]*>|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|(?P<id>\b[A-Za-z_]\w*)',re.S|re.M)
MARK = b'/* HMcn semantic names: generated ABI aliases */'


def tool(name, *args):
    exe = 'arm-none-eabi-' + name
    if os.getenv('ARM_GNU_BIN'):
        exe = str(Path(os.environ['ARM_GNU_BIN']) / (exe + ('.exe' if os.name=='nt' else '')))
    return subprocess.check_output([exe, *args, CN/'hmcn.elf'], text=True, encoding='utf8')


def sources():
    for directory in ('src','include'):
        for p in sorted((ROOT/directory).rglob('*')):
            if p.suffix in ('.h','.hh','.hpp','.c','.cc','.cpp','.inc','.inl') and p.is_file():
                if p.is_symlink() or not p.resolve().is_relative_to(ROOT):
                    raise ValueError(f'unsafe path {p}')
                yield p.relative_to(ROOT).as_posix(), p.read_bytes()


def module(a, source):
    stem=Path(source).stem
    if stem in MODULES:
        return ''.join(w.title() for w in stem.split('_'))
    return next(m for start,m in reversed(BANDS) if a>=start)


def existing(symbol):
    # Only decode simple GNU v2 names. Never guess overload parameter types.
    if re.search(r'08[0-9A-Fa-f]{6}|^(?:method|vfunc|unk|Unknown)',symbol):return ''
    if re.search(r'Unk|unknown',symbol,re.I):return ''
    match=re.fullmatch(r'(\w*?)__C?(\d+)([a-zA-Z]\w*)',symbol)
    if symbol.startswith('_._'):match=re.fullmatch(r'(_\.)_(\d+)(\w+)',symbol)
    if match:
        method,length,tail=match.groups(); cls=tail[:int(length)]
        if len(cls)!=int(length) or cls.startswith('Unk'):return ''
        if method=='_.':method='Destroy'
        if method=='':method='Construct'
        if method.startswith('_'):return ''
        return cls+'_'+method
    if '__' not in symbol and IDENT.fullmatch(symbol):return symbol
    return ''


def inventory():
    files=dict(sources()); by_stem={str(Path(p).with_suffix('')).replace('\\','/'):p for p in files}
    for directory in ('asm','src'):
        by_stem.update({directory+'/'+p.stem:directory+'/'+p.name for p in (ROOT/directory).glob('*.s')})
    spans=[]
    for a,n,stem in re.findall(r'0x(08[\da-f]{6})\s+0x([\da-f]+) build/((?:src|asm)/\S+)\.o', (CN/'hmcn.map').read_text('utf8')):
        p=int(a,16); size=int(n,16)
        if size and p<END:spans.append((p,p+size,by_stem.get(stem,'')))
    spans.sort();starts=[s[0] for s in spans]
    labels=collections.defaultdict(set)
    for path,raw in files.items():
        for name,old in re.findall(rb'\b(\w+)\s*\([^;{}()\n]*\)\s*asm\s*\(\s*"(func_08\w+)"',raw):
            if name!=old:labels[old.decode()].add((name.decode(),path))
    groups=collections.defaultdict(list)
    for line in tool('readelf','-sW').splitlines():
        v=line.split()
        if len(v)!=8 or v[3]!='FUNC' or not v[6].isdigit():continue
        a=int(v[1],16)&~1
        if 0x8000000<=a<END:groups[a].append(v[7])
    alias=collections.defaultdict(list)
    for name,addr in re.findall(r'\.set (\w+), (0x080[0-9A-F]{5})',(CN/'assets/cn_data_syms.s').read_text('utf8')):
        if re.fullmatch('[A-Za-z]\\w*',name) and not re.search('08[0-9a-fA-F]{6}|__',name):alias[int(addr,16)].append(name)
    rows=[]
    for a,group in sorted(groups.items()):
        names=sorted(set(group),key=lambda x:(not bool(ADDR.fullmatch(x)),x));old=names[0]
        i=bisect.bisect_right(starts,a)-1
        source=spans[i][2] if i>=0 and a<spans[i][1] else ''
        cat=module(a,source)
        if a in (0x80cfa7c,0x80cfae4):cat='LibC'
        if a in (0x80d07c4,0x80d07d4):cat='Interrupt'
        new=f'{cat}_{a:08X}';confidence='module';why='address band only'
        candidates=[existing(x) for x in names if existing(x)]
        if a in KNOWN:new,why=KNOWN[a],'reviewed: '+source
        elif labels[old] and len({n for n,_ in labels[old]})==1 and a not in (0x8008988,0x8008a70):
            n,f=sorted(labels[old])[0];new,why=cat+'_'+n.removeprefix('StateFn_'),'asm label: '+f
        elif candidates:
            n=candidates[0];new,why=(n if '_' in n else cat+'_'+n),'ELF: '+next(x for x in names if existing(x)==n)
        elif len(alias[a])==1 and ADDR.fullmatch(old):
            n=alias[a][0];new,why=cat+'_'+n,'CN .set: '+n
        if why!='address band only':confidence='high'
        if cat=='M4A' and not new.startswith('M4A_'):new='M4A_'+new
        if new.startswith(cat+'_'+cat+'_'):new=new[len(cat)+1:]
        if new=='Sound_SoundInit':new='Sound_Init'
        enable=bool((ADDR.fullmatch(old) or a==0x0800018C) and source in files)
        if why.startswith('asm label:') and new in {name for name,_ in labels[old]}:enable=False
        rows.append(dict(address=f'0x{a:08X}',current_name=old,semantic_name=new,category=cat,confidence=confidence,enabled='yes' if enable else 'no',source=source,evidence=why,aliases=';'.join(names[1:])))
    counts=collections.Counter(r['semantic_name'] for r in rows)
    for r in rows:
        if counts[r['semantic_name']]>1:r['semantic_name']+='_'+r['address'][2:]
    return rows


def atomic(p, data):
    with tempfile.NamedTemporaryFile(dir=p.parent,delete=False) as f:
        f.write(data);tmp=Path(f.name)
    os.replace(tmp,p)


def export(path):
    if STATE.exists():raise ValueError('restore before export')
    rows=inventory();previous={}
    if path.exists():previous={(r['address'],r['current_name']):r for r in load(path)}
    for row in rows:
        old=previous.pop((row['address'],row['current_name']),None)
        if old:
            for key in ('semantic_name','confidence','enabled','evidence'):row[key]=old[key]
    if previous:raise ValueError('existing rows not in ELF; export to a fresh --csv path instead')
    buf=io.StringIO(newline='');w=csv.DictWriter(buf,fieldnames=FIELDS,lineterminator='\n');w.writeheader();w.writerows(rows)
    atomic(path,buf.getvalue().encode('utf-8-sig'))
    print(len(rows),'function addresses;',collections.Counter(r['confidence'] for r in rows))


def load(path):
    with path.open(encoding='utf-8-sig',newline='') as f:
        reader=csv.DictReader(f)
        if reader.fieldnames!=FIELDS:raise ValueError('unexpected CSV columns')
        rows=list(reader)
    if not rows or any(None in r or None in r.values() for r in rows):raise ValueError('invalid CSV')
    return rows


def plan(args):
    mapping={}; seen=set()
    for row in load(args.csv):
        if row['enabled'] not in ('yes','no') or row['confidence'] not in ('high','module','medium','low'):raise ValueError(row['address'])
        if row['enabled']=='no' or (args.category and row['category'] not in args.category.split(',')):continue
        if row['confidence'] not in (('high',) if args.high_only else ('high','module')):continue
        old=row['current_name'];new=row['semantic_name']
        if old=='AgbMain__Fv':old='AgbMain'
        elif not ADDR.fullmatch(old):raise ValueError('not an address identifier: '+old)
        if not IDENT.fullmatch(new) or new.lower() in KEYWORDS or old in mapping or new in seen or ADDR.fullmatch(new) or new=='AgbMain':raise ValueError('invalid or duplicate name: '+new)
        seen.add(new);mapping[old.encode()]=new.encode()
    files=dict(sources());edits={};used=set();targets=set(mapping.values())
    for path,data in files.items():
        if MARK in data:raise ValueError('already renamed: '+path)
        ids={m['id'] for m in TOK.finditer(data) if m['id']}
        clashes=ids & targets
        if clashes:raise ValueError(f'identifier conflict in {path}: {clashes}')
        local=sorted(ids & mapping.keys())
        if not local:continue
        used.update(local);nl=b'\r\n' if b'\r\n' in data else b'\n'
        head=nl.join([MARK]+[b'#define '+mapping[k]+b' '+k for k in local])+nl
        changed=TOK.sub(lambda m:mapping.get(m['id'],m[0]),data)
        pos=3 if data.startswith(b'\xef\xbb\xbf') else 0
        edits[path]=(data,changed[:pos]+head+changed[pos:])
    print(f'{len(used)} identifiers in {len(edits)} files; {len(mapping)-len(used)} label-only or unused')
    for key in sorted(used)[:args.limit]:print(key.decode(),'->',mapping[key].decode())
    return edits,mapping


KEYWORDS=set('auto break case char const continue default do double else enum extern float for goto if int long register return short signed sizeof static struct switch typedef union unsigned void volatile while asm bool class delete false friend inline namespace new operator private protected public template this throw true try typename using virtual nullptr defined'.split())

def digest(data):return hashlib.sha256(data).hexdigest()


def apply(args):
    if STATE.exists():raise ValueError('restore first')
    changes,mapping=plan(args)
    if not changes:return
    # Store only hashes and the inverse dictionary. Recovery never overwrites later edits.
    state={'files':{p:[digest(x),digest(y)] for p,(x,y) in changes.items()},'reverse':{n.decode():k.decode() for k,n in mapping.items()}}
    with STATE.open('x',encoding='utf8') as f:json.dump(state,f)
    for path,(old,new) in changes.items():
        if (ROOT/path).read_bytes()!=old:raise ValueError('changed during apply: '+path)
        atomic(ROOT/path,new)


def restore():
    if not STATE.exists():print('already in original mode');return
    state=json.loads(STATE.read_text('utf8'));reverse={k.encode():v.encode() for k,v in state['reverse'].items()};changes={}
    for path,(before,after) in state['files'].items():
        f=ROOT/path
        if not any(f.resolve().is_relative_to(ROOT/d) for d in ('src','include')):raise ValueError(path)
        data=f.read_bytes()
        if digest(data)==before:continue
        if digest(data)!=after:raise ValueError('edited after apply; refusing to overwrite: '+path)
        clean=re.sub(rb'/\* HMcn semantic names: generated ABI aliases \*/\r?\n(?:#define \w+ \w+\r?\n)+',b'',data,count=1)
        clean=TOK.sub(lambda m:reverse.get(m['id'],m[0]),clean)
        if digest(clean)!=before:raise ValueError('cannot restore exactly: '+path)
        changes[f]=clean
    for f,data in changes.items():atomic(f,data)
    STATE.unlink();print('restored',len(changes),'files byte for byte')


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('command',choices=('export','preview','apply','restore','toggle'))
    ap.add_argument('--csv','--out',type=Path,default=CSV);ap.add_argument('--category');ap.add_argument('--high-only',action='store_true');ap.add_argument('--limit',type=int,default=12)
    args=ap.parse_args()
    if args.command=='export':export(args.csv)
    elif args.command=='restore' or (args.command=='toggle' and STATE.exists()):restore()
    elif args.command=='preview':plan(args)
    else:apply(args)

if __name__=='__main__':
    try:main()
    except (ValueError,OSError) as error:raise SystemExit(str(error))
