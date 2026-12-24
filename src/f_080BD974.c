/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
#undef EC

#define CF(p,t,o) (*(t *)((u8 *)(p)+(o)))
typedef struct {u32 w[4];} EntryCS;
typedef struct {u32 w[8];} BlockCS;
typedef struct {EntryCS *begin,*end,*unused,*cap;} VecCS;
typedef struct {void *ptr;u16 size,pad;} Part;
i32 SceneContext_GetTransferQueue(i32 *);
u32 TilePaletteManager_TilePool_ResolveHandle(i32,u32);
void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
void *func_080D314C(void *,const void *,u32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
void *SceneContext_GetResourceQueue(void*);
void func_0805E5A4(void *,i32);
i32 func_0805E634(void*);
void func_0805E6E0(void*,void*,u16,void*);
u16 func_080C0404(void*);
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
typedef struct {u8 b[32];} Raw;
typedef union {BlockCS block;EntryCS ent;Raw raw;} TmpU;
static inline void PushC(VecCS*v0,i32 p,u32 val,u32 n,i32 base){EntryCS e;VecCS*v=v0;PushBack(v,MakeUp(&e,p,(val<<5)+base,n));}
static inline void PushE(VecCS*v0,u8*t,i32 d){EntryCS r;VecCS*v;i32 data=CF(t,i32,0);i32 a;lblE:a=data;{u32 count=0;if(a)count=CF(t,u16,4);v=v0;{EntryCS*e=MakeUp(&r,a,d,count);PushBack(v,e);}}}
#define TILE(sl) TilePaletteManager_TilePool_ResolveHandle((i32)(sl),CF(sl,i32,4))
#define VCALL(AN,OUTEXPR) {TmpU T;void *root,*vt;u32 idx;u8 *frames;{void*an=AN;root=CF(an,void *,0);vt=CF(root,void *,0);idx=CF(an,u16,12)*4;frames=CF(an,u8*,4);}\
 T=((TmpU (*)(void *,i32))CF(vt,void *,16))(root,CF(frames,u16,idx));func_080D314C(&T,&T,32);OUTEXPR=T.block;}
#define PUSHC(F1,SL) {VecCS*v1=(VecCS *)SceneContext_GetTransferQueue((i32 *)p);u8*f1=p+F1;i32 p1=CF(f1,i32,0);u8*sl=SL;u32 val=TILE(sl);PushC(v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
#define PUSHES(F1,SL,F2,PAL) PUSHC(F1,SL) PushE((VecCS *)SceneContext_GetTransferQueue((i32 *)p),p+F2,PAL);
#define UP(AN,OUT,F1,SLO,F2,PAL) {BlockCS *out=(BlockCS*)(p+OUT);VCALL(CF(p,void*,AN),*out)} PUSHES(F1,p+SLO,F2,PAL)
typedef struct {u32 res;u16 idx;} RRef;
typedef struct {u16 x,y;u8 pad[0];} XY;
#define ENQ(R,P) {u8 *q=SceneContext_GetResourceQueue(p); RRef *r=(RRef*)(p+(R)); u32 res=r->res; u16 idx=0; if(res) idx=r->idx; func_0805E6E0(q,(void*)res,idx,CF(p,void*,P));}
#define ENQ2(R,P,L) {u8 *q=SceneContext_GetResourceQueue(p); RRef *r=(RRef*)(p+(R)); u32 d=r->res; u32 res; L: res=d; {u16 idx=0; if(res) idx=r->idx; func_0805E6E0(q,(void*)res,idx,CF(p,void*,P));}}
static inline void push(u8*l,Part*part){u32 c=*l;if(c<=127){Part*q=(Part*)(l+(c*8+4));q->ptr=part->ptr;q->size=part->size;*l=c+1;}}
static inline void pushS(u8*l,Part*part,u8*s){u32 c=*l;if(c<=127){Part*q=(Part*)(l+(c*8+4));q->ptr=part->ptr;q->size=CF(s,u16,0x444);*l=c+1;}}
void func_080BD974(u8 *p) {
 Part *part,*dst;u8 *list;u32 count;i32 i;
 if(p[0x60b]){part=(Part*)(p+0x448);i=2;do{
 push(SceneContext_GetResourceQueue(p),part);part++;i--;
 }while(i>=0);}
 pushS(SceneContext_GetResourceQueue(p),(Part*)(p+0x440),p);
 if(CF(p,u32,0x5a4)-2<=1||CF(p,u32,0x5a0)==2)ENQ(0x468,0x464)
 if(p[0x60b])ENQ2(0x490,0x48c,l1)
 ENQ2(0x4b8,0x4b4,l2)
 if(CF(p,u32,0x5a0)-4>1){if((i32)(func_0805E634(CF(p,void*,0x528))<<30)<0){UP(0x528,0x530,0x538,0x5d8,0x540,(MEM_PALETTE + 0x2C0))}if(CF(p,u32,0x5ac)==3)ENQ2(0x530,0x52c,l3)}
 else {if(p[0x60b])ENQ(0x530,0x52c)}
 if(CF(p,u32,0x5a0)!=3&&CF(p,u32,0x5a0)!=0)func_0805E5A4(CF(p,void*,0x4d8),func_080C0404(p));
 else if(p[0x60e]){func_0805E5A4(CF(p,void*,0x4d8),func_080C0404(p));p[0x60e]=0;}
 if((i32)(func_0805E634(CF(p,void*,0x4d8))<<30)<0){UP(0x4d8,0x4e0,0x4e8,0x5f0,0x4f0,(MEM_PALETTE + 0x340))}
 ENQ2(0x4e0,0x4dc,l4)
 if(p[0x60d]){XY **pp=(XY**)(p+0x504);(*pp)->x=p[0x608];(*pp)->y=80;
  {u8 *q=SceneContext_GetResourceQueue(p); RRef *r=(RRef*)(p+0x508); u32 res=r->res; u16 idx=0; if(res) idx=r->idx; func_0805E6E0(q,(void*)res,idx,*pp);}}
 if(p[0x60c])ENQ2(0x558,0x554,l5)
}
