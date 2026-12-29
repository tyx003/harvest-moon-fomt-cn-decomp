/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_GetTransferQueue func_08008918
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
void func_0805E5A4(void *,i32);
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
typedef struct {void *ptrA;u16 cntA;u8 pad06[2];void *ptrB;u16 cntB;u8 pad0E[0x12];} ResDescCE;
void sub_080D3964(ResDescCE *out, void *res, u16 index, i32 cb);
void func_080AF24C(void*);
i32 SceneContext_InputGetNewKeys(void*);
void func_080B2F4C(void*);void func_080B30E8(void*);void func_080B337C(void*);
void func_080B0140(void*,i32);void func_080B35DC(void*);
typedef union {ResDescCE rd;EntryCS ent;Raw raw;} TmpE;
void func_080B17C8(u8 *p) {
 TmpE tmp;
 i32 tick;
 u8 *bits;
 i32 i;
 u32 *flags;
 u32 one;
 void *anim,*old;
 void **slot;
 u8 *sprite;
 i32 *vt;
 tick=0;
 i=0;
 one=1;
 bits=p+0x91a;
 flags=(u32*)(p+0x848); do {*flags++=one;bits[i]=one;i++;}while(i<=4);
 anim=func_0805E568(func_080005D4(20),CF(p,i32,0x420),0,256);
 slot=(void**)(p+0x4b0);
 if(anim!=*slot)func_08000608(*slot);
 *slot=anim;
 func_0805E5A4(anim,0);
 {ResDescCE *dest;
 dest=(ResDescCE*)(p+0x4b8);
 sprite=*slot;vt=*(i32**)*(void**)sprite;
 { u16 off = *(u16*)(sprite+12); u16 idx = *(u16*)((u8*)*(void**)(sprite+4)+(off<<2)); tmp=((TmpE(*)(void*,i32))vt[4])(*(void**)sprite,idx); }
 func_080D314C(&tmp,&tmp,0x20);
 *dest=tmp.rd;
 }
 {VecCS*v1=(VecCS *)SceneContext_GetTransferQueue((i32 *)p);u8*f1=p+0x4c0;i32 p1=CF(f1,i32,0);u8*sl=p+0x890;u32 val=TilePaletteManager_TilePool_ResolveHandle((i32)sl,CF(sl,i32,4));PushC((EntryCS*)&tmp,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
 PushE((EntryCS*)&tmp,(VecCS *)SceneContext_GetTransferQueue((i32 *)p),p+0x4c8,(MEM_PALETTE + 0x260));
 func_080AF24C(p);
 while(CF(p,i32,0x838)==3){
  SceneContext_UpdateFrame((u8 **)p);SceneContext_InputUpdateKeys((i32 *)p);
  switch(CF(p,i32,0x83c)){
  case 0:func_080B2F4C(p);func_080B30E8(p);func_080B337C(p);
   {i32 t;t=tick+1;tick=t;func_080B0140(p,t);if(t==60)tick=0;}break;
  case 1:if(SceneContext_InputGetNewKeys(p)&8)func_080B35DC(p);break;
  }
  func_080AF24C(p);
 }
}
