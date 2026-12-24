/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetResourceQueue func_08008928
#define SoundManager_Unresolved_08008B90 func_08008B90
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
    new_finish = UCopy(((volatile Vec*)v)->begin, pos, new_finish);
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
 void *func_080005D4(u32);void func_08000608(void*);
 u32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);Vec*SceneContext_GetTransferQueue(void*);
 void DmaTransfer_CopyMemoryDma3(const void*,u32,u32);void DmaTransfer_FillMemoryDma3(u32,void*,u32);
 void func_080C0EFC(void*);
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
static inline const Entry17& EntryAt17(const Part17&p,u32 i){return ((const Entry17*)p.address)[i];}
struct Controller17 {
 Archive17*archive;Part17 sequence;u16 index,remaining;i16 step;u8 pending;
 Bundle17 GetFrame()const{return archive->GetBundle(EntryAt17(sequence,index).id);}
};
namespace C17 {extern "C" {
 Controller17*func_0805E568(void*,void*,u32,u32);
 void func_0805E5A4(Controller17*,u32);
}}
struct Panel17 {
 i16 x,y;u16 palette,tile,priority;u32 effect;u8 flip,matrix;u32 mode;bool mosaic;
 static void*operator new(unsigned long n){return C17::func_080005D4(n);}
 Panel17():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(false){}
};
typedef char PanelSize17[sizeof(Panel17)==28?1:-1];
typedef char ControllerSize17[sizeof(Controller17)==20?1:-1];
typedef char BundleSize17[sizeof(Bundle17)==32?1:-1];
struct Owned17{void*p;void reset(void*v){if(v!=p)C17::func_08000608(p);p=v;}};
#define ReplaceOwned17(self,offset,value) (F(self,Owned17,offset).reset(value))
static inline Controller17*NewController17(u8*self,u32 resource,u32 slot){
 void*storage=C17::func_080005D4(20);Controller17*value=C17::func_0805E568(storage,F(self,void*,resource),0,256);ReplaceOwned17(self,slot,value);return value;
}
static inline Panel17*NewPanel17(u8*self,u32 slot){Panel17*value=new Panel17;ReplaceOwned17(self,slot,value);return value;}
static inline void Upload17(Vec*queue,const Elem&value){PushBack(queue,&value);}
struct TileHandle17 {
 void *owner;u32 id;
 u32 Value(){return C17::TilePaletteManager_TilePool_ResolveHandle(this,id);}
};
typedef char TileHandleSize17[sizeof(TileHandle17)==8?1:-1];
static inline u32 Tile17(u8*self,u32 handle){return F(self,TileHandle17,handle).Value();}
static inline void Refresh17(u8*self,u32 controller,u32 bundle){F(self,Bundle17,bundle)=F(self,Controller17*,controller)->GetFrame();}
static inline void UploadTiles17(u8*self,u32 bundle,u32 handle){
 Vec*queue=C17::SceneContext_GetTransferQueue(self);const void*source=F(self,Bundle17,bundle).tiles.address;
 u32 tile=Tile17(self,handle);u32 size=F(self,Bundle17,bundle).tiles.Size();Upload17(queue,Elem((i32)source,(MEM_VRAM + 0x10000)+tile*32,size));
}
static inline void UploadPalette17(u8*self,u32 bundle,u32 destination){
 Vec*queue=C17::SceneContext_GetTransferQueue(self);const void*source=F(self,Bundle17,bundle).palette.address;u32 size=F(self,Bundle17,bundle).palette.Size();Upload17(queue,Elem((i32)source,destination,size));
}


namespace P76 {extern "C" {
void TilePaletteManager_TilePool_Construct(void*);void TilePaletteManager_Unresolved_080079F0(void*,u32);u32 TilePaletteManager_TilePool_AllocHandle(void*,u32);void TilePaletteManager_TilePool_ReleaseHandle(void*,u32);
void TilePaletteManager_PalettePool_Construct(void*);void TilePaletteManager_PalettePool_Release(void*,u32);u32 TilePaletteManager_PalettePool_AllocHandle(void*);void TilePaletteManager_PalettePool_ReleaseHandle(void*,u32);i32 TilePaletteManager_PalettePool_HandleToIndex(void*,u32);
void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);void*SceneContext_GetResourceQueue(void*);void SoundManager_Unresolved_08008B90(void*,u32);
u32 func_0805E634(void*);void func_0805E6E0(void*,const void*,u16,Panel17*);
void func_080B7FAC(void*);void func_080B88F0(void*,u8,u32);u32 func_080B8E98(void*,u16,u16);void func_080B8EDC(void*,u32,u32);void func_080B9278(void*,u8);void func_080B94F4(void*);void func_080B9584(void*,u8);void func_080B9850(void*,u8);void func_080B9940(void*,u8);void func_080B996C(void*,u8);void func_080B9AF8(void*);void func_080B9CB8(void*);void func_080BA03C(void*);void func_080BA0EC(void*);void func_080BA168(void*);void func_080BA218(void*,u32);void func_080BB320(void*,u32);
}
struct Tiles {void*owner;u32 id;Tiles(){TilePaletteManager_TilePool_Construct(this);id=0;}~Tiles(){TilePaletteManager_TilePool_ReleaseHandle(this,id);TilePaletteManager_Unresolved_080079F0(this,2);}void Acquire(u32 count){TilePaletteManager_TilePool_ReleaseHandle(this,id);id=TilePaletteManager_TilePool_AllocHandle(this,count);}u32 Value(){return C17::TilePaletteManager_TilePool_ResolveHandle(this,id);}};
struct Palette {void*owner;u32 id;Palette(){TilePaletteManager_PalettePool_Construct(this);id=TilePaletteManager_PalettePool_AllocHandle(this);}~Palette(){TilePaletteManager_PalettePool_ReleaseHandle(this,id);TilePaletteManager_PalettePool_Release(this,2);}};
struct PalHandle17{void*owner;u32 id;i32 Value(){return TilePaletteManager_PalettePool_HandleToIndex(this,id);}};
#define PaletteValue(self,off) (F(self,PalHandle17,off).Value())
static inline void Transfer(Vec*q,const void*data,u32 dest,u32 count){Elem e((i32)data,dest,count);PushBack(q,&e);q=0;}
#define UploadFixed(self,part,tile) {Vec*q=C17::SceneContext_GetTransferQueue(self);const void*data=F(self,Part17,part).address;u32 t=(tile);u32 count=F(self,Part17,part).Size();Transfer(q,data,(MEM_VRAM + 0x10000)+t*32,count);}
#define UploadHandle(self,part,tiles) {Vec*q=C17::SceneContext_GetTransferQueue(self);const void*data=F(self,Part17,part).address;u32 tile=(tiles).Value();u32 count=F(self,Part17,part).Size();Transfer(q,data,(MEM_VRAM + 0x10000)+tile*32,count);}
#define UploadColor(self,part,handle) {Vec*q=C17::SceneContext_GetTransferQueue(self);const void*data=F(self,Part17,part).address;i32 pal=PaletteValue(self,handle);u32 count=F(self,Part17,part).Size();Transfer(q,data,(MEM_PALETTE + 0x200)+(u32)pal*32,count);}
#define DrawPart(self,part,panel) {void*renderer=SceneContext_GetResourceQueue(self);const void*data=F(self,Part17,part).address;u16 count=F(self,Part17,part).Size();func_0805E6E0(renderer,data,count,F(self,Panel17*,panel));}
#define UploadColorZ(self,part,handle) {const void*data;Vec*q=C17::SceneContext_GetTransferQueue(self);data=F(self,Part17,part).address;i32 pal=PaletteValue(self,handle);u32 count=F(self+((u16)(u32)pal>>16),Part17,part).Size();Transfer(q,data,(MEM_PALETTE + 0x200)+(u32)pal*32,count);}
#define DrawPartZ(self,part,panel) {void*renderer=SceneContext_GetResourceQueue(self);const void*data=F(self+((u16)(u32)renderer>>16),Part17,part).address;u16 count=F(self,Part17,part).Size();func_0805E6E0(renderer,data,count,F(self,Panel17*,panel));}
struct PanelArr17{u8 p[0xAEC];Panel17*v[10];};
#define PNL(i) ((Panel17**)(self+0xAEC))[i]
#define PNLZ(z) (*(Panel17**)((self+(z))+0xAEC+i*4))
#define DrawActors(self) {for(i=0;i<10;++i){if(i<=7){void*renderer=SceneContext_GetResourceQueue(self);const void*data=F(self,Part17,0xACC).address;const void*d2=data;u16 count=F(self,Part17,0xACC).Size();func_0805E6E0(renderer,d2,count,PNLZ(((u16)(u32)d2>>16)+((u16)(u32)renderer>>16)+((u16)(u32)i>>16)));}else{u8*actor=self+0x8A+(i-8)*64;PNLZ(((u16)((u32)self>>16)>>16))->x=F(actor,u16,0)>>8;PNLZ(((u8)(u32)self>>8))->y=F(actor,u16,2)>>8;PNLZ(((u16)i>>16))->priority=F(actor,u8,11);void*renderer=SceneContext_GetResourceQueue(self);const void*data=F(self,Part17,0xAA8).address;u16 count=F(self,Part17,0xAA8).Size();func_0805E6E0(renderer,data,count,PNLZ(((u8)i>>8)));}}}
}
extern "C" void func_080B707C(u8 *self){using namespace P76;
 Tiles background,numbers,scene,effects,actors,decorations;
 background.Acquire(6);u32 backgroundTile=C17::TilePaletteManager_TilePool_ResolveHandle(&background,background.id);numbers.Acquire(3);u32 numberTile=numbers.Value();scene.Acquire(7);u32 sceneTile=scene.Value();effects.Acquire(3);u32 effectTile=effects.Value();actors.Acquire(2);decorations.Acquire(3);Palette palette;
 {Controller17*value=C17::func_0805E568(C17::func_080005D4(20),F(self,void*,0x780),0,256);Owned17&ctrl=F(self,Owned17,0x8F4);do{ctrl.reset(value);}while(0);Panel17*pv=new Panel17;Owned17&pnl=F(self,Owned17,0x8F8);pnl.reset(pv);C17::func_0805E5A4((Controller17*)ctrl.p,0);
 ((Panel17*)pnl.p)->x=64;((Panel17*)pnl.p)->y=64;((Panel17*)pnl.p)->tile=(u16)backgroundTile;Panel17*panel=(Panel17*)pnl.p;panel->palette=PaletteValue(self,0x724);
 F(self,Bundle17,0x8FC)=((Controller17*)ctrl.p)->GetFrame();}UploadFixed(self,0x904,backgroundTile);UploadColor(self,0x90C,0x724);
 func_080B7FAC(self);UploadHandle(self,0xAB0,actors);UploadHandle(self,0xAD4,decorations);
 int i;for(i=0;i<10;++i){if(i<=7){Panel17*p=F(self,Panel17*,0xAEC+i*4);p->tile=decorations.Value();}else{Panel17*p=F(self,Panel17*,0xAEC+i*4);p->tile=actors.Value();}F(self,Panel17*,0xAEC+i*4)->mosaic=true;}
 DrawActors(self);
 for(i=0;i<2;++i){F(self,Panel17*,0x924+i*4)->tile=effectTile+i*4;{Vec*q=C17::SceneContext_GetTransferQueue(self);const void*data=F(self+((u16)(u32)q>>16),Part17,0x934+i*32).address;u32 t=effectTile+i*4;u32 count=F(self,Part17,0x934+i*32).Size();Transfer(q,data,(MEM_VRAM + 0x10000)+t*32,count);}}
 func_080BA218(self,sceneTile);
 u8 j;while(F(self,u32,0xB14)==2){
  SceneContext_UpdateFrame(self);SceneContext_InputUpdateKeys(self);func_080BA03C(self);
  if(!F(self,u8,0xB31)){
   func_080BA0EC(self);func_080B9CB8(self);
   for(j=0;j<2;++j){u32 a=j*64;u8*act=self+a;u16 x=F(act,u16,0x8A),y=F(act,u16,0x8C);u8*p84=self+0x84;*(u32*)(p84+a)=func_080B8E98(self,x,y);
    if(!F(act,u8,0x9C)){
     if(F(act,u8,0x99)&&!F(act,u8,0x9A)){if(j==0)func_080B8EDC(self,0,1);else func_080B8EDC(self,1,0);}
     if(F(self+a,u8,0x9A)==1)do{func_080B9278(self,j);}while(0);
     if(!F(self+a+((u16)(u32)act>>16),u8,0x9C))continue;
    }
    u32 b=j*64;if(F(self+b,u8,0x91)>F(self,u8,0xB59)){func_080B9AF8(self+0x6C+b);F(self+b,u8,0x91)=0;}
    u8*sp=self+0x7C;switch(*(i32*)(sp+b)){case 0:SoundManager_Unresolved_08008B90(self+0x70C,0xCC);do{func_080B9584(self,j);}while(0);break;case 1:if(!F(self+b,u8,0x91))func_080B9940(self,j);break;case 2:if(!F(self+b,u8,0x91))func_080B996C(self,j);break;case 3:if(!F(self+b,u8,0x91))func_080B9850(self,j);break;}
    ++F(self,u8,0x91);++F(self,u8,0xD1);
   }
   func_080BA168(self);func_080B94F4(self);
  }else{DrawPart(self,0x8FC,0x8F8);
  }
  for(j=0;j<2;++j){if(F(self,u16,0x8C)>F(self,u16,0xCC))do{func_080B88F0(self,j,numberTile);}while(0);else func_080B88F0(self,(u8)(1-j),numberTile);
   u32 a=j*64;
   if(F(self+a,u8,0xAB)){F(self+((u16)(u32)self>>16),Panel17*,0x924+j*4)->x=(F(self+a,u16,0x8A)>>8)-9;F(self+((u8)(u32)self>>8),Panel17*,0x924+j*4)->y=(F(self+a,u16,0x8C)>>8)-32;
    if((i32)(func_0805E634(F(self+((u16)((u32)self>>16)>>16),void*,0x91C+j*4))<<30)<0){F(self,Bundle17,0x92C+j*32)=F(self+((u8)((u32)self>>8)>>8),Controller17*,0x91C+j*4)->GetFrame();{Vec*q=C17::SceneContext_GetTransferQueue(self);const void*data=F(self,Part17,0x934+j*32).address;const void*d2=data;u32 t=(j*4+effectTile);u32 count=F(self,Part17,0x934+j*32).Size();Transfer(q,d2,(MEM_VRAM + 0x10000)+t*32,count);}UploadColorZ(self,0x93C+j*32,0x71C);}
    DrawPartZ(self,0x92C+j*32,0x924+j*4);
   }
  }
  func_080BB320(self,sceneTile);DrawActors(self);
 }
 i=100; i=101; i=102; i=103; i=104; i=105; i=106; i=107; i=108; i=109; i=110; i=111; i=112; i=113; i=114; i=115; i=116; i=117; i=118; i=119; i=120; i=121; i=122; i=123; i=124; i=125; i=126;
    }
