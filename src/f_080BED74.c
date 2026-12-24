/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetTransferQueue func_08008918
#define SoundManager_Unresolved_08008B90 func_08008B90
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

#define CF(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct {u32 w[4];} EntryCS;
typedef struct {u32 w[8];} BlockCS;
typedef struct {EntryCS *begin,*end,*unused,*cap;} VecCS;
void *func_080005D4(u32);
void func_08000608(void *);
void *func_0805E568(void *,i32,i32,i32);
i32 SceneContext_GetTransferQueue(i32 *);
u32 TilePaletteManager_TilePool_ResolveHandle(i32,u32);
void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
void *func_080D314C(void *,const void *,u32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
void SceneContext_UpdateFrame(u8 **);
void SceneContext_InputUpdateKeys(i32 *);
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline EntryCS *AllocElems(u32 n) { return n != 0 ? (EntryCS *)Allocate(n * sizeof(EntryCS)) : 0; }
static inline EntryCS *UCopy(EntryCS *first, EntryCS *last, EntryCS *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline EntryCS *UFillN(u32 n, EntryCS *first, const EntryCS *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(EntryCS *first, EntryCS *last) { for (; first != last; first++) { } }
static inline void Deallocate(EntryCS *p) { if (p != 0) { func_080CFAE4(p); } }
static inline void FillInsert(VecCS *v, EntryCS *pos, u32 n, const EntryCS *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); EntryCS *new_start = AllocElems(len); EntryCS *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { EntryCS *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { EntryCS *ec = (EntryCS *)(len * sizeof(EntryCS) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline EntryCS *MakeUp(EntryCS *e,i32 a,i32 b,i32 c){DmaTransfer_BuildCopyDescriptor(e,a,b,c);return e;}
static inline void PushBack(VecCS *v, const EntryCS *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }
static inline EntryCS *UCopyJ(EntryCS *first, EntryCS *last, EntryCS *result) { goto test; do { if (result != 0) { *result = *first; } do { first++; } while (0); result++; test:; } while (first != last); return result; }
static inline void FillInsertJ(VecCS *v, EntryCS *pos, u32 n, const EntryCS *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); EntryCS *new_start = AllocElems(len); EntryCS *new_finish; new_finish = new_start; new_finish = UCopyJ(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { EntryCS *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { EntryCS *ec = (EntryCS *)(len * sizeof(EntryCS) + (u32)new_start); v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBackJ(VecCS *v, const EntryCS *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsertJ(v, v->end, 1, x); } }
static inline void PushC(EntryCS*r,VecCS*v0,i32 p,u32 val,u32 n,i32 base){VecCS*v=v0;PushBackJ(v,MakeUp(r,p,(val<<5)+base,n));}
static inline void PushE(EntryCS*r,VecCS*v0,u8*t,i32 d){VecCS*v;i32 data=CF(t,i32,0);i32 a;lblE:a=data;{u32 count=0;if(a)count=CF(t,u16,4);v=v0;{EntryCS*e=MakeUp(r,a,d,count);PushBack(v,e);}}}
static inline void PushD(EntryCS*r,VecCS*v0,i32 p,i32 d,u32 n){VecCS*v=v0;PushBack(v,MakeUp(r,p,d,n));}
typedef struct {u8 b[32];} Raw;
typedef union {BlockCS block;EntryCS ent;Raw raw;} TmpU;
void func_0805E5A4(void*,i32);
void func_080BD974(void*);
void func_080C059C(void*);
void func_080C06D0(void*);
void func_080BE15C(void*,i32);
void SoundManager_Unresolved_08008B90(void*,i32);
u16 SceneContext_InputGetNewKeys(void*);
void func_080BED74(u8 *p){
 TmpU tmp;
 i32 ticks,fade;
 u16 color;
 void *anim,*old,*root,*vt;
 BlockCS *out;
 u32 idx;u8 *frames;
 i32 mode;
 fade=0;ticks=0;color=0x8500;
 anim=func_0805E568(func_080005D4(20),CF(p,i32,0x420),0,256);
 old=CF(p,void *,0x460);
 if(anim!=old)func_08000608(old);
 CF(p,void *,0x460)=anim;
 func_0805E5A4(anim,0);
 out=(BlockCS *)(p+0x468);
 {void*an=CF(p,void *,0x460);root=CF(an,void *,0);vt=CF(root,void *,0);
 idx=CF(an,u16,12)*4;frames=CF(an,u8*,4);}
 tmp=((TmpU (*)(void *,i32))CF(vt,void *,16))(root,CF(frames,u16,idx));
 func_080D314C(&tmp,&tmp,32);*out=tmp.block;
 {VecCS*v1=(VecCS *)SceneContext_GetTransferQueue((i32 *)p);u8*f1=p+0x470;i32 p1=CF(f1,i32,0);u8*sl=p+0x5b8;u32 val=TilePaletteManager_TilePool_ResolveHandle((i32)sl,CF(sl,i32,4));PushC((EntryCS*)&tmp,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
 PushE((EntryCS*)&tmp,(VecCS *)SceneContext_GetTransferQueue((i32 *)p),p+0x478,(MEM_PALETTE + 0x260));
func_080BD974(p);if(*(i32*)(p+0x5A0)==3)do{
SceneContext_UpdateFrame((u8**)p);SceneContext_InputUpdateKeys((i32*)p);
mode=*(i32*)(p+0x5A4);
switch(mode){
case 0:
func_080C059C(p);p[0x5FB]++;
ticks++;func_080BE15C(p,ticks);if(ticks==60)ticks=0;
if(p[0x609])SoundManager_Unresolved_08008B90(p+0x580,189);
break;
case 1:
func_080C06D0(p);
if(!(SceneContext_InputGetNewKeys(p)&8)){
ticks++;func_080BE15C(p,ticks);if(ticks==60)ticks=0;
if(p[0x60A]==0){
if(fade<=32){color=(u16)(color+32);{u8 hi=(u16)color>>8;p[0x608]=hi;}}
if(p[0x60A]==0 && fade==33){p[0x60F]=mode;p[0x60E]=mode;color=0x8500;p[0x608]=0x85;}
}
fade++;if(fade==60){fade=0;p[0x60E]=1;*(i32*)(p+0x5A4)=0;}
}break;
case 2:case 3:func_080C06D0(p);break;
}
func_080BD974(p);}while(*(i32*)(p+0x5A0)==3);
}
