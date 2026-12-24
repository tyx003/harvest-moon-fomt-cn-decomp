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
typedef struct {EntryCS *begin,*end,*unused,*cap;} VecCS;
void *SceneContext_GetTransferQueue(void *);
u8 *SceneContext_GetResourceQueue(void *);
u32 TilePaletteManager_TilePool_ResolveHandle(void *,u32);
void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
void *func_080D314C(void *,const void *,u32);
void *func_080CFA7C(u32);
void *func_080D3378(u32);
void func_080CFAE4(void *);
void func_0805E5A4(void *,u16);
i32 func_0805E634(void *);
void func_0805E6E0(void *,u32,u16,void *);
u16 func_080B33C4(void *);
u16 func_080B33F0(void *,i32);
u16 func_080B340C(void *,i32);
u16 func_080B3428(void *,i32);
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
static inline void PushC(EntryCS*r,VecCS*v0,i32 p,u32 val,u32 n,i32 base){VecCS*v=v0;PushBack(v,MakeUp(r,p,(val<<5)+base,n));}
static inline void PushE(EntryCS*r,VecCS*v0,u8*t,i32 d){VecCS*v;i32 data=CF(t,i32,0);i32 a;lblE:a=data;{u32 count=0;if(a)count=CF(t,u16,4);v=v0;{EntryCS*e=MakeUp(r,a,d,count);PushBack(v,e);}}}
typedef struct {u8 b[32];} Raw;
typedef struct {void *ptrA;u16 cntA;u8 pad06[2];void *ptrB;u16 cntB;u8 pad0E[0x12];} ResDescCE;
typedef union {ResDescCE rd;EntryCS ent;Raw raw;} TmpE;
typedef struct {u32 res; u16 idx;} RRef;
static inline void PushRef(u8 *q, RRef *r){ u32 n=*q; if(n<=0x7f){ RRef *s=(RRef*)(q+(n*8+4)); s->res=r->res; s->idx=r->idx; *q=n+1; } }
static inline void Enq(u8 *q, RRef *r, void **pos){ u32 res=r->res; u16 idx=0; if(res) idx=r->idx; func_0805E6E0(q,res,idx,*pos); }
#define ENQ(R,P) {u8 *q=SceneContext_GetResourceQueue(p); RRef *r=(RRef*)(p+(R)); u32 res=r->res; u16 idx=0; if(res) idx=r->idx; func_0805E6E0(q,res,idx,CF(p,void*,P));}
#define ENQ2(R,P,L) {u8 *q=SceneContext_GetResourceQueue(p); RRef *r=(RRef*)(p+(R)); u32 d=r->res; u32 res; L: res=d; {u16 idx=0; if(res) idx=r->idx; func_0805E6E0(q,res,idx,CF(p,void*,P));}}
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
static inline u8 *Ix(u8 *b, i32 x){ return b + x; }
#define LOADREC(DST,SLOT) {ResDescCE *dest=(ResDescCE*)(DST); u8 *an=*(u8**)(SLOT); i32 *vt=*(i32**)*(void**)an; {u16 off=*(u16*)(an+12); u16 idx=*(u16*)((u8*)*(void**)(an+4)+(off<<2)); tmp=((TmpE(*)(void*,i32))vt[4])(*(void**)an,idx);} func_080D314C(&tmp,&tmp,0x20); *dest=tmp.rd;}
#define AT(T,OFF,K) ({u8*t_=(u8*)((OFF)+(i32)p); t_+=(K); (T*)t_;})
#define PUSHE2(OFF,K,D) {VecCS*v0=SceneContext_GetTransferQueue(p); VecCS*v; i32 d; u32 cnt; d=*AT(i32,OFF,K); {u8*t2=(u8*)AT(i32,OFF,K); i32 x=*(i32*)t2; cnt=0; if(x) cnt=*(u16*)(t2+4);} v=v0; PushBack(v,MakeUp(&tmp.ent,d,D,cnt));}
#define ENQ3(OFF,K,POS) {u8 *qq=SceneContext_GetResourceQueue(p); u32 res; u16 idx; res=*AT(u32,OFF,K); {u8*t2=(u8*)AT(u32,OFF,K); u32 x=*(u32*)t2; idx=0; if(x) idx=*(u16*)(t2+4);} func_0805E6E0(qq,res,idx,POS);}

void func_080AF24C(u8 *p) {
 TmpE tmp;
 i32 i;
 i32 o,off;
 if(p[0x92A]) {
  RRef *r=(RRef*)(p+0x448);
  i=0; do { PushRef(SceneContext_GetResourceQueue(p),r); r++; i++; } while(i<=2);
  ENQ(0x468,0x464);
  ENQ(0x490,0x48c);
 }
 {u8 *q=SceneContext_GetResourceQueue(p); u32 *rp=(u32*)(p+0x440); u32 n=*q; if(n<=0x7f){ RRef *sl=(RRef*)(q+(n*8+4)); sl->res=*rp; sl->idx=CF(p,u16,0x444); *q=n+1; }}
 if(CF(p,i32,0x83c)==1 || CF(p,i32,0x838)==2) ENQ(0x4b8,0x4b4);
 ENQ2(0x4e0,0x4dc,lq1);
 CF(CF(p,void*,0x504),u16,0)=p[0x8e0];
 if((CF(p,i32,0x838)!=3 || CF(p,i32,0x83c)==0) && p[0x929]) {
  func_0805E5A4(CF(p,void*,0x500),func_080B33C4(p)); p[0x929]=0;
 }
 if((func_0805E634(CF(p,void*,0x500))<<30)<0) {
  LOADREC(p+0x508,p+0x500);
  {VecCS*v1=SceneContext_GetTransferQueue(p);u8*f1=p+0x510;i32 p1=CF(f1,i32,0);u8*sl=p+0x8b0;u32 val=TilePaletteManager_TilePool_ResolveHandle(sl,CF(sl,i32,4));PushC(&tmp.ent,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
  PushE(&tmp.ent,SceneContext_GetTransferQueue(p),p+0x518,(MEM_PALETTE + 0x2A0));
 }
 ENQ2(0x508,0x504,lq2);
 {void **a708=(void**)(p+0x708);
 for(i=0;i<=4;i++) {
  u8 *q; u16 zz[1];
  o=i*4; zz[0]=0;
  {void *h=a708[i]; CF(h,u16,2)=*Ix(p+0x8e1,i)-24;}
  if(*(i32*)Ix(p+0x85c,o)) {
   {u8 *fl=Ix(p+0x91f,i); u8 c=*fl; q=(u8*)(o+(i32)p); if(c){func_0805E5A4(CF(q,void*,0x6f4),func_080B3428(p,i));*fl=zz[0];}}
   if((func_0805E634(CF(q,void*,0x6f4))<<30)<0) {
    off=i*32; LOADREC(p+0x71c+off,q+0x6f4);
    {VecCS*v1=SceneContext_GetTransferQueue(p);u8*f1=p+0x724+off;i32 p1=CF(f1,i32,0);u8*sl=p+0x8c8;u32 val=o+TilePaletteManager_TilePool_ResolveHandle(sl,CF(sl,i32,4));PushC(&tmp.ent,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
    PUSHE2(i*32,0x72c,(MEM_PALETTE + 0x360));
   }
   ENQ3(i*32,0x71c,a708[i]);
  }
 }}
 {void **a62c=(void**)(p+0x62c);
 for(i=0;i<=4;i++) {
  u8 *q; u16 zz[1];
  o=i*4; zz[0]=0;
  {void *h=a62c[i]; CF(h,u16,2)=*Ix(p+0x8e1,i);}
  if((u32)(*(i32*)Ix(p+0x848,o)-5)>1) {
   {u8 *fl=Ix(p+0x91a,i); u8 c=*fl; q=(u8*)(o+(i32)p); if(c){func_0805E5A4(CF(q,void*,0x618),func_080B340C(p,i));*fl=zz[0];}}
   if((func_0805E634(CF(q,void*,0x618))<<30)<0) {
    off=i*32; LOADREC(p+0x640+off,q+0x618);
    {VecCS*v1=SceneContext_GetTransferQueue(p);u8*f1=p+0x648+off;i32 p1=CF(f1,i32,0);u8*sl=p+0x8c0;u32 val=o+TilePaletteManager_TilePool_ResolveHandle(sl,CF(sl,i32,4));PushC(&tmp.ent,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
    PUSHE2(i*32,0x650,(MEM_PALETTE + 0x340));
   }
   ENQ3(i*32,0x640,a62c[i]);
  }
 }}
 CF(CF(p,void*,0x52c),u16,0)=p[0x8e0];
 ENQ2(0x530,0x52c,lq3);
 for(i=0;i<=4;i++) {
  {void *h=CF(p,void*,0x6e0+i*4); CF(h,u16,2)=*Ix(p+0x8e1,i);}
  {u8 *q=SceneContext_GetResourceQueue(p); RRef *r=(RRef*)(p+0x530); u32 d=r->res; u32 res; lq4: res=d; {u16 idx=0; if(res) idx=r->idx; func_0805E6E0(q,res,idx,(void*)((u32)CF(p,void*,0x6e0+i*4)+HZ(q)));}}
 }
 for(i=0;i<=4;i++) {
  i32 x; i32 o4;
  o4=i*4;
  x=*(i32*)Ix(p+0x870,o4);
  if(x!=2) {
   i32 st; u8 *q; u8 *b;
   func_0805E5A4(*AT(void*,o4,0x550),func_080B33F0(p,i));
   st=func_0805E634(*AT(void*,i*4,0x550))<<30;
   off=i*32;
   if(st<0) {
    q=(u8*)(o4+(i32)p); b=(u8*)(off+(i32)p);
    LOADREC(b+0x578,q+0x550);
    {VecCS*v1=SceneContext_GetTransferQueue(p);u8*f1;i32 p1;u8*sl;u32 val;b+=0x580;f1=b;p1=CF(f1,i32,0);sl=p+0x8b8;val=i*4+TilePaletteManager_TilePool_ResolveHandle(sl,CF(sl,i32,4));PushC(&tmp.ent,v1,p1,val,CF(f1,i32,0)?CF(f1,u16,4):0,(MEM_VRAM + 0x10000));}
    PUSHE2(i*32,0x588,(MEM_PALETTE + 0x320));
   }
   {u8 *qq=SceneContext_GetResourceQueue(p); u32 res; u16 idx; res=*AT(u32,i*32,0x578); {u32 x; b=(u8*)(i*32+(i32)p); b+=0x578; x=*(u32*)b; idx=0; if(x) idx=*(u16*)(b+4);} func_0805E6E0(qq,res,idx,*AT(void*,i*4,0x564));}
  }
 }
 do{do{do{if(p[0x92b]) ENQ2(0x7ec,0x7e8,lq5);}while(0);}while(0);}while(0);
}
