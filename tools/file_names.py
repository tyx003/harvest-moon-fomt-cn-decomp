#!/usr/bin/env python3
"""Build and safely apply semantic source-file names for HMcn.

The first command is intentionally metadata-only:
  export   -> functions_files.csv
  preview  -> proposed file moves
  apply    -> move files + rewrite only build source paths in the linker script
  restore  -> reverse the last apply, refusing to overwrite later edits

Function symbol names are not changed here. This is a file/module catalogue.
"""
from __future__ import annotations
import argparse,csv,hashlib,json,re,shutil,subprocess,tempfile
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];CN=ROOT/'recon/fomt_cn';LDS=CN/'fomt_cn.lds';CSV=ROOT/'functions_files.csv';STATE=CN/'.file-name-state.json';END=0x80E4E0C
BANDS=[(0x8000000,'system'),(0x8000914,'intro_scene'),(0x80037A8,'new_game_text'),(0x8007130,'hardware'),(0x8009A50,'farm'),(0x800DB0C,'item'),(0x801002C,'game_scene'),(0x8010328,'script_field'),(0x801F85C,'entity'),(0x8031E70,'actor_entity'),(0x8034A80,'npc_entity'),(0x8035114,'entity_ai'),(0x803D698,'npc_state'),(0x803EB08,'script_vm'),(0x804F578,'script_ui'),(0x8050C24,'ui'),(0x809AB10,'animal_npc'),(0x809E23C,'world'),(0x80D0558,'font'),(0x80D0D4C,'m4a'),(0x80D2F00,'bios'),(0x80D30C4,'call_via'),(0x80D3100,'libc'),(0x80D3378,'runtime')]
SPECIAL={'main':'system_main','intro_scene_08000914':'intro_scene_main','intro_scene_08000E1C':'intro_scene_load','intro_scene_080035E0':'intro_scene_draw','entity':'entity','entity_actor':'actor_entity','npc_entity':'npc_entity','state_all':'npc_state','script_engine':'script_engine','m4a_1':'m4a_engine','m4a':'m4a_api'}
KNOWN={'f_08034C94':'npc_entity_schedule','f_08036CFC':'npc_idle_animation','f_08039ED8':'npc_color_coordinate','f_080A40D0':'world_map_header','f_080D05AC':'font_glyph_copy','f_080D2F30':'memory_copy_bytes','f_080D3100':'libc_memcmp','f_080D314C':'libc_memcpy','f_080D31B0':'libc_memmove','f_080D323C':'libc_memset','f_080D3294':'libc_strcat','f_080D32E0':'libc_strcpy','f_080D3330':'libc_strlen'}
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def obj_rows():
 text=(CN/'hmcn.map').read_text('utf8');out=[]
 for a,n,stem in re.findall(r'0x(08[\da-f]{6})\s+0x([\da-f]+) (?:build/)?src/(\S+)\.o',text):
  a=int(a,16);n=int(n,16)
  if a<END and n:out.append((a,n,stem))
 return out
def module(a):return next(x for lo,x in reversed(BANDS) if a>=lo)
def proposed(stem,a):
 if stem in KNOWN:return KNOWN[stem],'high','reviewed function mapping'
 if stem in SPECIAL:return SPECIAL[stem],'high','existing semantic source module'
 if not stem.startswith('f_') and not re.match(r'(sub|code)_08',stem):return stem,'high','existing semantic filename'
 return f'{module(a)}_{a:08X}', 'module', 'address band placeholder'
def export(out):
 rows=[];seen=set()
 for a,n,stem in obj_rows():
  old='src/'+stem+'.'+('cc' if (ROOT/'src'/ (stem+'.cc')).exists() else 'c')
  if old in seen:continue
  seen.add(old);new,conf,evi=proposed(stem,a);p=ROOT/old
  rows.append(dict(address=f'0x{a:08X}',size=f'0x{n:X}',current_file=old,semantic_file='src/'+new+p.suffix,category=module(a),confidence=conf,enabled='no',evidence=evi))
 with out.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['address','size','current_file','semantic_file','category','confidence','enabled','evidence']);w.writeheader();w.writerows(rows)
 print('wrote',len(rows),'file mappings')
def load(p):
 with p.open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def preview(p):
 rows=load(p);n=0
 for r in rows:
  if r['current_file']!=r['semantic_file'] and r['enabled']=='yes':print(r['current_file'],'->',r['semantic_file'],r['confidence']);n+=1
 print(n,'enabled moves')
 def apply(p):
  if STATE.exists():raise SystemExit('restore first')
 rows=load(p);moves=[];targets=set()
 for r in rows:
  if r['enabled']!='yes':continue
  if r['confidence'] not in ('high','module'):raise SystemExit('only high/module may apply: '+r['current_file'])
  src=ROOT/r['current_file'];dst=ROOT/r['semantic_file']
  if not src.is_file() or dst.exists() or not str(dst).startswith(str(ROOT/'src')):raise SystemExit('unsafe move: '+str(dst))
  moves.append((r['current_file'],r['semantic_file'],digest(src)));targets.add(r['current_file'])
 if len({x[1] for x in moves})!=len(moves):raise SystemExit('duplicate target')
 oldlds=LDS.read_bytes();newlds=oldlds
 for old,new,_ in moves:newlds=newlds.replace(('/'+old.rsplit('/',1)[-1].rsplit('.',1)[0]+'.o').encode(),('/'+new.rsplit('/',1)[-1].rsplit('.',1)[0]+'.o').encode())
 # build.py has a few source-name-specific compiler/post-processing rules.
 build=ROOT/'recon/fomt_cn/build.py'; oldbuild=build.read_bytes(); newbuild=oldbuild
 for old,new,_ in moves:
  newbuild=newbuild.replace(old.encode(),new.encode())
  newbuild=newbuild.replace((old.rsplit('/',1)[-1]).encode(),(new.rsplit('/',1)[-1]).encode())
 if b'src/intro_scene_main.cc' in newbuild and b'"src/intro_scene_main.cc"' not in newbuild:
  raise SystemExit('build.py path rewrite needs review')
 # build.py discovers sources by glob, so only the linker object path needs renaming.
 state={'moves':moves,'lds_before':hashlib.sha256(oldlds).hexdigest(),'lds_after':hashlib.sha256(newlds).hexdigest(),'build_before':hashlib.sha256(oldbuild).hexdigest(),'build_after':hashlib.sha256(newbuild).hexdigest()}
 STATE.write_text(json.dumps(state,indent=2),encoding='utf8')
 for old,new,_ in moves:(ROOT/old).rename(ROOT/new)
 LDS.write_bytes(newlds);build.write_bytes(newbuild);print('moved',len(moves),'files')
def restore():
 if not STATE.exists():print('no file-name state');return
 s=json.loads(STATE.read_text('utf8'));now=digest(LDS);build=ROOT/'recon/fomt_cn/build.py'
 if now!=s['lds_after'] or digest(build)!=s['build_after']:raise SystemExit('linker/build script changed after apply; refusing restore')
 for old,new,h in reversed(s['moves']):
  src=ROOT/new;dst=ROOT/old
  if not src.is_file() or dst.exists() or digest(src)!=h:raise SystemExit('source changed or target exists: '+new)
  src.rename(dst)
 before=LDS.read_bytes();# restore only exact path substitutions via manifest
 for old,new,h in s['moves']:before=before.replace(('/'+new.rsplit('/',1)[-1].rsplit('.',1)[0]+'.o').encode(),('/'+old.rsplit('/',1)[-1].rsplit('.',1)[0]+'.o').encode())
 LDS.write_bytes(before)
 # reverse the same exact path substitutions in build.py
 b=build.read_bytes()
 for old,new,h in s['moves']:
  b=b.replace(old.encode(),new.encode()) if False else b.replace(new.encode(),old.encode())
  b=b.replace(new.rsplit('/',1)[-1].encode(),old.rsplit('/',1)[-1].encode())
 if hashlib.sha256(b).hexdigest()!=s['build_before']:raise SystemExit('cannot restore build.py exactly')
 build.write_bytes(b);STATE.unlink();print('restored',len(s['moves']))
def main():
 p=argparse.ArgumentParser();p.add_argument('command',choices=['export','preview','apply','restore']);p.add_argument('--csv',type=Path,default=CSV);a=p.parse_args()
 if a.command=='export':export(a.csv)
 elif a.command=='preview':preview(a.csv)
 elif a.command=='apply':apply(a.csv)
 else:restore()
if __name__=='__main__':main()
