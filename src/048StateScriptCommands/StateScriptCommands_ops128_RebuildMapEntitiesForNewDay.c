/* HMcn semantic names: generated ABI aliases */
#define StateScriptCommands_ops128_RebuildMapEntitiesForNewDay func_080149CC
#include "prelude.h"

typedef struct OwnerTmp2 { void *p; void **ref; void *saved; } OwnerTmp2;
void sub_08010F68(void *);
#define FieldObjectRuntime_Create func_0801F910
void FieldObjectRuntime_Create(void **,void *,void *,i32);
void _call_via_r1(void *,void *);
void *_call_via_r2(void *,i32,void *);
void _call_via_r3(void *,i32,i32,void *);
extern u8 D_0300040C[];
static inline void invoke2(void *p) { _call_via_r1(p,*(void **)(*(u8 **)p+0x138)); }
static inline void *invoke3(void *p) { return _call_via_r2(p,0,*(void **)(*(u8 **)p+0x40)); }
static inline void rel2(void *p) { if(p) _call_via_r2(p,3,*(void **)(*(u8 **)p+8)); }
static inline void set2(void **p,void *v) {if(v!=*p) rel2(*p); *p=v;}
void StateScriptCommands_ops128_RebuildMapEntitiesForNewDay(void *a) {
u8 *o=*(u8 **)((u8 *)a+4);
OwnerTmp2 f;
void **slot; void *q; u8 *x; u8 *g; u32 v; i32 d; void *vt;
set2((void **)(o+0xA8),NULL);
sub_08010F68(*(void **)(o+0x8C));
slot=(void **)(o+0xA8);
 FieldObjectRuntime_Create(&f.p,*(void **)(o+0x8C),*(void **)(o+0x88),0);
q=f.p; f.ref=&f.p; f.saved=q; f.p=NULL;
set2(slot,f.saved); rel2(f.p);
invoke2(*(void **)(o+0xA8));
x=invoke3(*(void **)(o+0xA8));
g=*(u8 **)D_0300040C;
if(g[0x36C]) {v=(u32)(*(u16 *)(g+0x374)<<27)>>27; d=(v<=5?6:30)-v; vt=*(void **)(x+0x14); _call_via_r3(x,d*7,-(d*2),*(void **)((u8 *)vt+0x64));}
}
