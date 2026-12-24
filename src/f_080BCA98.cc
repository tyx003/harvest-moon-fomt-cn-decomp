/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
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
        if (result != 0) { *result = *first; }
    }
    return result;
}
static inline Elem *UFillN(u32 n, Elem *first, const Elem *x) {
    for (; n != 0; n--, first++) {
        if (first != 0) { *first = *x; }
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
    new_finish = UCopy(((volatile Vec*)v)->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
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
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}




}

struct Size17 { Size17() {} Size17(u32 x, u32 y) : w(x), h(y) {} i16 w, h; };
#define F(p,T,o) (*(T*)((u8*)(p)+(o)))
namespace C17 {extern "C" {
 void *func_080005D4(u32);void func_08000608(void*);
 u32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);Vec*SceneContext_GetTransferQueue(void*);
 void DmaTransfer_CopyMemoryDma3(const void*,u32,u32);void DmaTransfer_FillMemoryDma3(u32,void*,u32);
 void func_080C0EFC(void*);
 void func_0804E5C8(struct Size17,void*,u32);
 void func_0804E98C(u32,u8*,u32);
 void func_0804E780(struct Size17,void*,u32,u32,const u8*,u32,u32);
 void *func_080D314C(void*,const void*,u32);
}}
struct Sprite17 {u32 first,second;};
namespace C17 {extern "C" Sprite17 func_0804E8BC(i32,i32,u32,u32,u32,u32,u32);}
struct Part17 {const void*address;u16 count;u32 Size()const{return address?count:0;}};
struct Bundle17 {
 Part17 sprites,tiles,palette,other;
 Bundle17(const Bundle17&r){C17::func_080D314C(this,&r,sizeof(*this));}
};
struct Archive17 {virtual ~Archive17();virtual Part17 GetEntry(u32)const;virtual Bundle17 GetBundle(u32)const;};
struct Entry17 {u16 id,duration;};
struct Controller17 {
 Archive17*archive;Part17 sequence;u16 index,remaining;i16 step;u8 pending;
 Bundle17 GetFrame()const{Archive17*a=archive;void**vt=*(void***)a;u32 i=index*4;const u8*f=(const u8*)sequence.address;return ((Bundle17(*)(Archive17*,u32))vt[4])(a,*(const u16*)(f+i));}
};
namespace C17 {extern "C" {
 Controller17*func_0805E568(void*,void*,u32,u32);
 void func_0805E5A4(Controller17*,u32);
}}
struct Panel17 {
 i16 x,y;u16 palette,tile,priority;u32 effect;u8 flip,matrix;u32 mode;bool mosaic;
 Panel17():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(false){}
};
static inline Panel17*InitPanel17(Panel17*p){u8 z=0;p->x=0;p->y=0;p->palette=0;p->tile=0;p->priority=0;p->effect=0;p->flip=z;p->matrix=z;p->mode=0;p->mosaic=z;return p;}
typedef char PanelSize17[sizeof(Panel17)==28?1:-1];
typedef char ControllerSize17[sizeof(Controller17)==20?1:-1];
typedef char BundleSize17[sizeof(Bundle17)==32?1:-1];
#define ReplaceOwned17(self,offset,value) ({void*_v=(value);void*_o=F(self,void*,offset);if(_v!=_o)C17::func_08000608(_o);F(self,void*,offset)=_v;})
#define NewController17(self,resource,slot) ({void*_s=C17::func_080005D4(20);Controller17*_c=C17::func_0805E568(_s,F(self,void*,resource),0,256);ReplaceOwned17(self,slot,_c);_c;})
#define NewPanel17(self,slot) ({Panel17*_p=InitPanel17((Panel17*)C17::func_080005D4(28));ReplaceOwned17(self,slot,_p);_p;})
static inline const Elem*Addr17(const Elem&e){return &e;}
static inline void Upload17(Vec*queue,const Elem&value){PushBack(queue,Addr17(value));}
struct TileHandle17 {
 void *owner;u32 id;
 u32 Value(){return C17::TilePaletteManager_TilePool_ResolveHandle(this,id);}
};
typedef char TileHandleSize17[sizeof(TileHandle17)==8?1:-1];
#define Tile17(self,handle) (C17::TilePaletteManager_TilePool_ResolveHandle(&F(self,TileHandle17,handle),F(self,TileHandle17,handle).id))
#define Refresh17(self,controller,bundle) (F(self,Bundle17,bundle)=F(self,Controller17*,controller)->GetFrame())
#define UploadTiles17(self,bundle,handle) ({Vec*_q=C17::SceneContext_GetTransferQueue(self);u8*_f=&F(self,u8,(bundle)+8);i32 _p=*(i32*)_f;u8*_h=&F(self,u8,handle);u32 _t=C17::TilePaletteManager_TilePool_ResolveHandle(_h,*(u32*)(_h+4));Upload17(_q,Elem(_p,(MEM_VRAM + 0x10000)+_t*32,*(i32*)_f?*(u16*)(_f+4):0));})
#define UploadPalette17(self,bundle,destination) ({Vec*_v0=C17::SceneContext_GetTransferQueue(self);u8*_t=&F(self,u8,(bundle)+16);i32 _d=*(i32*)_t;i32 _a;_a=_d;{u32 _n=0;if(_a)_n=*(u16*)(_t+4);Vec*_v=_v0;Upload17(_v,Elem(_a,destination,_n));}})


namespace C17 {extern "C" void func_080BC8FC(void*);}
extern "C" void func_080BCA98(u8*const self){
 C17::DmaTransfer_CopyMemoryDma3(*(const void**)0x080F97D4,(MEM_PALETTE + 0x320),32);C17::func_080BC8FC(self);
 *(u16*)(MEM_PALETTE + 0x24A)=*(u16*)(MEM_PALETTE + 0x322);*(u16*)(MEM_PALETTE + 0x24C)=*(u16*)(MEM_PALETTE + 0x324);*(u16*)(MEM_PALETTE + 0x24E)=31;*(u16*)(MEM_PALETTE + 0x250)=0x675E;
 C17::DmaTransfer_FillMemoryDma3(0,self+0x440,8);u8 decimal[8];C17::func_0804E98C(F(self,u8,0x5FD),decimal,0);
 *(u16*)(MEM_PALETTE + 0x240)=0x3E0;*(u16*)(MEM_PALETTE + 0x242)=0x303;*(u16*)(MEM_PALETTE + 0x244)=0x4F15;*(u16*)(MEM_PALETTE + 0x246)=0x7FFF;*(u16*)(MEM_PALETTE + 0x248)=0x52F8;
 C17::func_0804E5C8(Size17(4,2),self+12,0);u32 color=1;C17::func_0804E780(Size17(4,2),self+12,0,0,decimal,0,color);
 {u32 tile;u32 size;Upload17(C17::SceneContext_GetTransferQueue(self),Elem((i32)(self+12),(tile=Tile17(self,0x5B0),size=256,(MEM_VRAM + 0x10000)+tile*32),size));}
 F(self,Sprite17,0x440)=C17::func_0804E8BC(200,8,Tile17(self,0x5B0),2,0,2,1);
 NewController17(self,0x41C,0x460);NewPanel17(self,0x464);C17::func_0805E5A4(F(self,Controller17*,0x460),0);
 F(self,Panel17*,0x464)->x=64;F(self,Panel17*,0x464)->y=64;
 Panel17*panel=F(self,Panel17*,0x464);panel->tile=Tile17(self,0x5B8);F(self,Panel17*,0x464)->palette=3;
 Refresh17(self,0x460,0x468);UploadTiles17(self,0x468,0x5B8);UploadPalette17(self,0x468,(MEM_PALETTE + 0x260));
 NewController17(self,0x428,0x4B0);NewPanel17(self,0x4B4);C17::func_0805E5A4(F(self,Controller17*,0x4B0),0);
 F(self,Panel17*,0x4B4)->x=192;F(self,Panel17*,0x4B4)->y=0;
 panel=F(self,Panel17*,0x4B4);panel->tile=Tile17(self,0x5D0);F(self,Panel17*,0x4B4)->palette=5;F(self,Panel17*,0x4B4)->priority=1;F(self,Panel17*,0x4B4)->mosaic=true;
 Refresh17(self,0x4B0,0x4B8);UploadTiles17(self,0x4B8,0x5D0);UploadPalette17(self,0x4B8,(MEM_PALETTE + 0x2A0));
 NewController17(self,0x430,0x528);NewPanel17(self,0x52C);C17::func_0805E5A4(F(self,Controller17*,0x528),0);
 F(self,Panel17*,0x52C)->x=128;F(self,Panel17*,0x52C)->y=48;
 panel=F(self,Panel17*,0x52C);panel->tile=Tile17(self,0x5D8);F(self,Panel17*,0x52C)->palette=6;
 Refresh17(self,0x528,0x530);UploadTiles17(self,0x530,0x5D8);UploadPalette17(self,0x530,(MEM_PALETTE + 0x2C0));
 NewController17(self,0x42C,0x4D8);panel=NewPanel17(self,0x4DC);panel->x=133;panel->y=80;panel->tile=Tile17(self,0x5F0);
 F(self,Panel17*,0x4DC)->palette=10;F(self,Panel17*,0x4DC)->priority=1;F(self,Panel17*,0x4DC)->mosaic=true;
 NewController17(self,0x42C,0x500);NewPanel17(self,0x504);C17::func_0805E5A4(F(self,Controller17*,0x500),0x91A);
 panel=F(self,Panel17*,0x504);panel->tile=Tile17(self,0x5E8);F(self,Panel17*,0x504)->palette=8;F(self,Panel17*,0x504)->priority=1;F(self,Panel17*,0x504)->mosaic=true;
 Refresh17(self,0x500,0x508);UploadTiles17(self,0x508,0x5E8);UploadPalette17(self,0x508,(MEM_PALETTE + 0x300));
}
