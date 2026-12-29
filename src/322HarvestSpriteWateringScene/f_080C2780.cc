/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" {
extern void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
struct Elem {
 Elem(){}
 Elem(i32 source,i32 destination,i32 size) { DmaTransfer_BuildCopyDescriptor(this,source,destination,size); }
 i32 a,b,c,d;
};
typedef struct { Elem *begin; Elem *end; i32 pad; Elem *cap; } Vec;
extern void *func_080CFA7C(i32);
extern void func_080CFAE4(void *);
extern void *func_080D3378(i32);

static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) {
    void *p = func_080CFA7C(bytes);
    if (p == 0) { p = func_080D3378(bytes); }
    return p;
}
static inline Elem *AllocElems(u32 n) { return n != 0 ? (Elem *)Allocate(n * 16) : 0; }
static inline Elem *UCopy(Elem *first, Elem *last, Elem *result) {
    for (; first != last; first++, result++) {
        if (result != 0) { new (result) Elem(*first); }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { new (first) Elem(*x); }
    }
    return first;
}
static inline void Destroy(Elem *first, Elem *last) {
    for (; first != last; first++) { }
}
static inline void Deallocate(Elem *p) { if (p != 0) { func_080CFAE4(p); } }

static inline void FillInsert(Vec *v, Elem *pos, u32 n, const Elem *x) {
    u32 old_size = v->end - v->begin;
    u32 len = old_size + *Max(&old_size, &n);
    Elem *new_start = AllocElems(len);
    Elem *new_finish;
    new_finish = new_start;
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { new (new_finish) Elem(*x); }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; }
}

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->cap) {
        if (v->end != 0) { new (v->end) Elem(*x); }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}




}

#define F(p,T,o) (*(T*)((u8*)(p)+(o)))
namespace C17 {extern "C" {
 void *sub_080005E8(u32);void sub_0800061C(void*);
 u32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);Vec*SceneContext_GetTransferQueue(void*);
 void DmaTransfer_CopyMemoryDma3(const void*,u32,u32);void DmaTransfer_FillMemoryDma3(u32,void*,u32);
 void func_080C0EF4(void*);
 void func_0804E5C8(u32,void*,u32);
 void func_0804E98C(u32,u8*,u32);
 void sub_0804E96C(u32,void*,u32,u32,const u8*,u32,u32);
 void *func_080D314C(void*,const void*,u32);
}}
struct Sprite17 {u32 first,second;};
namespace C17 {extern "C" Sprite17 sub_0804EAA8(i32,i32,u32,u32,u32,u32,u32);}
struct Part17 {const void*address;u16 count;u32 Size()const{return address?count:0;}};
struct Bundle17 {
 Part17 sprites,tiles,palette,other;
 Bundle17(const Bundle17&r){C17::func_080D314C(this,&r,sizeof(*this));}
};
struct Archive17 {virtual ~Archive17();virtual Part17 GetEntry(u32)const;virtual Bundle17 GetBundle(u32)const;};
struct Entry17 {u16 id,duration;};
struct Controller17 {
 Archive17*archive;Part17 sequence;u16 index,remaining;i16 step;u8 pending;
 Bundle17 GetFrame()const{return archive->GetBundle(*(const u16*)((const u8*)sequence.address+(index<<2)));}
};
namespace C17 {extern "C" {
 Controller17*sub_0805E838(void*,void*,u32,u32);
 void func_0805E5A4(Controller17*,u32);
}}
struct Panel17 {
 i16 x,y;u16 palette,tile,priority;u32 effect;u8 flip,matrix;u32 mode;bool mosaic;
 Panel17():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(false){}
};
typedef char PanelSize17[sizeof(Panel17)==28?1:-1];
typedef char ControllerSize17[sizeof(Controller17)==20?1:-1];
typedef char BundleSize17[sizeof(Bundle17)==32?1:-1];
static inline void ReplaceOwned17(u8*self,u32 offset,void*value){void*old=F(self,void*,offset);if(value!=old)C17::sub_0800061C(old);F(self,void*,offset)=value;}
static inline Controller17*NewController17(u8*self,u32 resource,u32 slot){
 void*storage=C17::sub_080005E8(20);Controller17*value=C17::sub_0805E838(storage,F(self,void*,resource),0,256);ReplaceOwned17(self,slot,value);return value;
}
static inline Panel17*NewPanel17(u8*self,u32 slot){Panel17*value=new(C17::sub_080005E8(28))Panel17;ReplaceOwned17(self,slot,value);return value;}
static inline void Upload17(Vec*queue,const Elem&value){PushBack(queue,&value);}
struct TileHandle17 {
 void *owner;u32 id;
 u32 Value(){return C17::TilePaletteManager_TilePool_ResolveHandle(this,id);}
};
typedef char TileHandleSize17[sizeof(TileHandle17)==8?1:-1];
static inline u32 Tile17(u8*self,u32 handle){return F(self,TileHandle17,handle).Value();}
struct AnimatedPanel84 {Controller17 *controller;Panel17 *panel;Bundle17 frame;void Refresh(){frame=controller->GetFrame();}};
typedef char AnimatedPanelSize84[sizeof(AnimatedPanel84)==40?1:-1];
static inline void Refresh17(u8*self,u32 controller,u32 bundle){F(self,AnimatedPanel84,controller).Refresh();}


namespace C84 {extern "C" {u8*SceneContext_GetResourceQueue(void*);u32 func_0805E634(void*);u16 func_080C755C(void*);void func_0805E6E0(void*,const void*,u16,Panel17*);}}
#define WORD(o,n) F(o,u32,n)
#define PTR(o,n) F(o,void*,n)
#define REF(o,n) ((Part17*)((u8*)(o)+(n)))
static inline u32 refSize(const Part17*r){return r->Size();}
#define DRAWX(PO,PAN) {void*renderer=C84::SceneContext_GetResourceQueue(o);const void*q0=REF(o,PO)->address;const void*qq=q0;u16 m=0;if(qq)m=REF(o,PO)->count;C84::func_0805E6E0(renderer,qq,m,PAN);}
#define DRAWP(PO,PP) DRAWX(PO,(Panel17*)*(PP))
#define DRAW(PO,SO) DRAWX(PO,F(o,Panel17*,SO))
struct Sprite84 {u32 first;u16 second;};
#define TILE(sl) C17::TilePaletteManager_TilePool_ResolveHandle((sl),F(sl,u32,4))
static inline Elem *MakeUp(Elem *e,i32 a,i32 b,i32 c){DmaTransfer_BuildCopyDescriptor(e,a,b,c);return e;}
static inline void PushC(Vec*v0,i32 p,u32 val,u32 n,i32 base){Elem e;Vec*v=v0;PushBack(v,MakeUp(&e,p,(val<<5)+base,n));}
static inline void PushE(Vec*v0,u8*t,i32 d){Elem r;Vec*v;i32 data=F(t,i32,0);i32 a;lblE:a=data;{u32 count=0;if(a)count=F(t,u16,4);v=v0;{Elem*e=MakeUp(&r,a,d,count);PushBack(v,e);}}}
#define PUSHES(F1,SL,F2,PAL) {Vec*v1=C17::SceneContext_GetTransferQueue(o);u8*f1=o+F1;i32 p1=F(f1,i32,0);u8*sl=SL;u32 val=TILE(sl);PushC(v1,p1,val,F(f1,i32,0)?F(f1,u16,4):0,(MEM_VRAM + 0x10000));} PushE(C17::SceneContext_GetTransferQueue(o),o+F2,PAL);
#define FRAME(an,OUT) {Bundle17 *out=(Bundle17*)(o+OUT);*out=(*an)->GetFrame();}
static inline void AppendSprite84(u8*q,const Part17*r){u32 n=*q;if(n<=127){u8*p=q+4+n*8;F(p,u32,0)=(u32)r->address;F(p,u16,4)=r->count;*q=n+1;}}
extern "C" void func_080C2780(u8 *o) {


 Vec *v;
 Part17 *r;
 i16 **positions;
 u8 *flags;
 u32 asset,dest;
 i32 state,i;
 i32 y;
 if(o[0x96B]) {
  DRAW(0x7A0,0x79C)DRAW(0x7C8,0x7C4)DRAW(0x7F0,0x7EC)
  r=REF(o,0x778);i=3;
  do { AppendSprite84(C84::SceneContext_GetResourceQueue(o),r);r++;i--; }while(i>=0);
 }
 {u8*q=C84::SceneContext_GetResourceQueue(o);const Part17*r=REF(o,0x548);u32 n=*q;if(n<=127){u8*p=q+4+n*8;F(p,u32,0)=(u32)r->address;F(p,u16,4)=F(o,u16,0x54C);*q=n+1;}}
 state=WORD(o,0x89C);
 if((state==4 && WORD(o,0x8A4)==1)||(state==3 && WORD(o,0x8A0)!=2))
  DRAW(0x558,0x554)
 DRAW(0x580,0x57C)
 if(o[0x96D])DRAW(0x758,0x754)
 if(WORD(o,0x8BC)==9) {
  F(o,Panel17*,0x72C)->x=o[0x8B4]-8;
  F(o,Panel17*,0x72C)->y=o[0x8B5]-32;
  {Controller17**an=(Controller17**)(o+0x728);u32 st=C84::func_0805E634(*an);
   if((i32)(st<<30)<0){if((i32)(st<<29)<0)(*an)->step=0;FRAME(an,0x730) PUSHES(0x738,o+0x86C,0x740,(MEM_PALETTE + 0x300))}}
  DRAW(0x730,0x72C)
 }
 if(o[0x8C5]) {
  i32 st=WORD(o,0x89C);
  if(st!=2 && st!=0) { F(o,Panel17*,0x5F4)->x=o[0x8B4];F(o,Panel17*,0x5F4)->y=o[0x8B5]+15; }
  else { F(o,Panel17*,0x5F4)->x=o[0x97D];F(o,Panel17*,0x5F4)->y=o[0x97E]; }
  {Controller17**an=(Controller17**)(o+0x5F0);if((i32)(C84::func_0805E634(*an)<<30)<0){FRAME(an,0x5F8) PUSHES(0x600,o+0x84C,0x608,(MEM_PALETTE + 0x280))}}
  DRAW(0x5F8,0x5F4)
 }
 F(o,Panel17*,0x5A4)->x=o[0x8B4];
 F(o,Panel17*,0x5A4)->y=o[0x8B5];
 if(o[0x8C4]) { Controller17*controller=F(o,Controller17*,0x5A0);u16 sequence=C84::func_080C755C(o);C17::func_0805E5A4(controller,sequence);o[0x8C4]=0; }
 {Controller17**an=(Controller17**)(o+0x5A0);if((i32)(C84::func_0805E634(*an)<<30)<0){FRAME(an,0x5A8) PUSHES(0x5B0,o+0x87C,0x5B8,(MEM_PALETTE + 0x380))}}
 DRAW(0x5A8,0x5A4)
 positions=(i16 **)(o+0x6A4);flags=o+0x905;i=24;
 do {if(*flags)DRAWP(0x708,positions);positions++;flags+=4;do{do{i--;}while(0);}while(0);}while(i>=0);
 if(o[0x96C]) {
  F(o,Panel17*,0x5CC)->x=o[0x8B4];F(o,Panel17*,0x5CC)->y=o[0x8B5];
  DRAW(0x5D0,0x5CC)
 }
 positions=(i16 **)(o+0x61C);flags=o+0x904;i=24;
 do {if(*flags)DRAWP(0x680,positions);positions++;flags+=4;do{do{i--;}while(0);}while(0);}while(i>=0);
}
