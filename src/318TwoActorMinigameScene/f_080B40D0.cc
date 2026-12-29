/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_Release func_0800718C
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_ReleaseHandle func_080073E8
#define TilePaletteManager_PalettePool_RetainHandle func_08007464
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_Construct func_0800787C
#define TilePaletteManager_Unresolved_080079F0 func_080079F0
#define TilePaletteManager_TilePool_AllocHandle func_08007B5C
#define TilePaletteManager_TilePool_ReleaseHandle func_08007C30
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#define ScreenFade_StartTowardZero func_08009354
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
}
// Original STLport _vector.h VectorBase and _alloc.h allocator proxy.
template<class T> struct NativeAllocatorLayout {
 T*allocate(u32)const;
 void deallocate(T*,u32)const;
};
template<class T> struct NativeAllocProxy:NativeAllocatorLayout<T> {T*data;};
template<class T> struct NativeVectorBase {T*begin;T*end;NativeAllocProxy<T>storage;};
struct Vec:NativeVectorBase<Elem> {};
typedef char NativeVectorSize[sizeof(Vec)==16?1:-1];
typedef char NativeProxySize[sizeof(NativeAllocProxy<Elem>)==8?1:-1];
typedef char NativeVectorStart[((u32)&((Vec*)0)->begin)==0?1:-1];
typedef char NativeVectorFinish[((u32)&((Vec*)0)->end)==4?1:-1];
typedef char NativeVectorAllocator[((u32)&((Vec*)0)->storage)==8?1:-1];
typedef char NativeVectorCapacity[((u32)&((Vec*)0)->storage.data)==12?1:-1];
extern "C" {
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
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->storage.data = ec; }
}

static inline void PushBack(Vec *v, const Elem *x0) { const Elem *x = x0;
    if (v->end != v->storage.data) {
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
 static void*operator new(unsigned long n){return C17::func_080005D4(n);}
 Panel17():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(false){}
};
typedef char PanelSize17[sizeof(Panel17)==28?1:-1];
typedef char ControllerSize17[sizeof(Controller17)==20?1:-1];
typedef char BundleSize17[sizeof(Bundle17)==32?1:-1];
struct Owned17{void*p;void reset(void*v){if(v!=p)C17::func_08000608(p);p=v;}};
#define ReplaceOwned17(self,OFF,VALUE) (F(self,Owned17,OFF).reset(VALUE))
#define NewController17(self,RES,SLOT) ({void*_st=C17::func_080005D4(20);Controller17*_cv=C17::func_0805E568(_st,F(self,void*,RES),0,256);ReplaceOwned17(self,SLOT,_cv);_cv;})
#define NewPanel17(self,SLOT) ({Panel17*_pv=new Panel17;ReplaceOwned17(self,SLOT,_pv);_pv;})
static inline void Upload17(Vec*queue,const Elem&value){PushBack(queue,&value);}
struct TileHandle17 {
 void *owner;u32 id;
 u32 Value(){return C17::TilePaletteManager_TilePool_ResolveHandle(this,id);}
};
typedef char TileHandleSize17[sizeof(TileHandle17)==8?1:-1];
static inline u32 Tile17(u8*self,u32 handle){return F(self,TileHandle17,handle).Value();}
#define Refresh17(self,C,B) (F(self,Bundle17,B)=F(self,Controller17*,C)->GetFrame())
static inline void UploadTiles17(u8*self,u32 bundle,u32 handle){
 Vec*queue=C17::SceneContext_GetTransferQueue(self);const void*source=F(self,Bundle17,bundle).tiles.address;
 u32 tile=Tile17(self,handle);u32 size=F(self,Bundle17,bundle).tiles.Size();Upload17(queue,Elem((i32)source,(MEM_VRAM + 0x10000)+tile*32,size));
}
static inline void UploadPalette17(u8*self,u32 bundle,u32 destination){
 Vec*queue=C17::SceneContext_GetTransferQueue(self);const void*source=F(self,Bundle17,bundle).palette.address;u32 size=F(self,Bundle17,bundle).palette.Size();Upload17(queue,Elem((i32)source,destination,size));
}


namespace P46 {extern "C" {
void TilePaletteManager_TileHandleSet_Init(void*);void TilePaletteManager_TileHandleSet_Destroy(void*,u32);void TilePaletteManager_PaletteHandleSet_Init(void*);void TilePaletteManager_PaletteHandleSet_Destroy(void*,u32);
void TilePaletteManager_TilePool_Construct(void*);void TilePaletteManager_Unresolved_080079F0(void*,u32);u32 TilePaletteManager_TilePool_AllocHandle(void*,u32);void TilePaletteManager_TilePool_ReleaseHandle(void*,u32);
void TilePaletteManager_PalettePool_Construct(void*);void TilePaletteManager_PalettePool_Release(void*,u32);u32 TilePaletteManager_PalettePool_AllocHandle(void*);void TilePaletteManager_PalettePool_ReleaseHandle(void*,u32);u32 TilePaletteManager_PalettePool_RetainHandle(void*,u32);i32 TilePaletteManager_PalettePool_HandleToIndex(void*,u32);
void*func_08050A4C(void*,i32,i32,i32,i32,void*,void*);void func_08050A98(void*,i32);void func_08050BDC(void*,u32);
u32 func_08050AC0(void*);u32 func_08050AC8(void*,void*,void*,void*,void*,void*,void*);void func_08050AE8(void*);void func_08050B00(void*);void func_08050B18(void*,const void*);void func_08050BBC(void*,const void*,const void*,const void*,i32,i32,i32);i32 func_08050B7C(void*);void func_08050B64(void*);void func_08050B70(void*);
void func_080B5004(void*);void func_080BA6D0(void*,u32);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);i32 func_080B9CF8(void*,i32);void func_080BB320(void*,u32);void func_080B94F4(void*);void func_080B88F0(void*,u8,u32);
void*SceneContext_GetInput(void*);void*SceneContext_GetDisplayRegs(void*);void*SceneContext_GetResourceQueue(void*);void*SceneContext_GetTaskQueue(void*);void*SceneContext_GetEvents(void*);void ScreenFade_StartTowardZero(void*,i32,i32,i32);u32 func_0805E634(void*);void func_0805E6E0(void*,const void*,u16,Panel17*);
extern u8 D_081075BC[];
}
struct LockA{u32 state;LockA(){TilePaletteManager_TileHandleSet_Init(this);}~LockA(){TilePaletteManager_TileHandleSet_Destroy(this,2);}};
struct LockB{u32 state;LockB(){TilePaletteManager_PaletteHandleSet_Init(this);}~LockB(){TilePaletteManager_PaletteHandleSet_Destroy(this,2);}};
struct Tiles{void*owner;u32 id;Tiles(const Tiles&);Tiles(){TilePaletteManager_TilePool_Construct(this);id=0;}~Tiles(){TilePaletteManager_TilePool_ReleaseHandle(this,id);TilePaletteManager_Unresolved_080079F0(this,2);}void Acquire(u32 n){TilePaletteManager_TilePool_ReleaseHandle(this,id);id=TilePaletteManager_TilePool_AllocHandle(this,n);}u32 Value(){return C17::TilePaletteManager_TilePool_ResolveHandle(this,id);}};
struct Palette{void*owner;u32 id;Palette(){TilePaletteManager_PalettePool_Construct(this);id=TilePaletteManager_PalettePool_AllocHandle(this);}Palette(const Palette&r){TilePaletteManager_PalettePool_Construct(this);id=TilePaletteManager_PalettePool_RetainHandle(this,r.id);}~Palette(){TilePaletteManager_PalettePool_ReleaseHandle(this,id);TilePaletteManager_PalettePool_Release(this,2);}};
extern "C" void func_080BBCBC(void*,Palette);
struct Owners{LockA a;LockB b;};static inline void NewDialog(u8*self);static inline void Reset46(void**slot,void*value){void*old=*slot;if(value!=old&&old)func_08050A98(old,3);*slot=value;}static inline void SetDialog(u8*self,void*value){void*old=F(self,void*,0x718);if(value!=old&&old)func_08050A98(old,3);F(self,void*,0x718)=value;}
struct PalHandle17{void*owner;u32 id;i32 Value(){return TilePaletteManager_PalettePool_HandleToIndex(this,id);}};
#define PaletteValue(self) (F(self,PalHandle17,0x71C).Value())
#define TileUpload(self,part,tile) {Vec*_q=C17::SceneContext_GetTransferQueue(self);const void*_d=F(self,Part17,part).address;u32 _c=F(self,Part17,part).Size();{Vec*_v=_q;_q=0;Upload17(_v,Elem((i32)_d,(MEM_VRAM + 0x10000)+(tile)*32,_c));}}
#define PaletteUpload(self,part) {const void*_d;Vec*_q=C17::SceneContext_GetTransferQueue(self);_d=F(self,Part17,part).address;i32 _pl=PaletteValue(self);u32 _c=F(self+((u16)(u32)_pl>>16),Part17,part).Size();{Vec*_v=_q;_q=0;Upload17(_v,Elem((i32)_d,(MEM_PALETTE + 0x200)+(u32)_pl*32,_c));}}
#define DrawPart(self,part,panel) {void*_r=SceneContext_GetResourceQueue(self);const void*_d=F(self,Part17,part).address;u16 _c=F(self,Part17,part).Size();func_0805E6E0(_r,_d,_c,F(self,Panel17*,panel));}
#define Position(self,i) {F(self,Panel17*,0x924+(i)*4)->x=(F(self,u16,0x8A+(i)*64)>>8)-9;F(self,Panel17*,0x924+(i)*4)->y=(F(self,u16,0x8C+(i)*64)>>8)-32;}
#define DrawPartZ(self,part,panel) {void*renderer=SceneContext_GetResourceQueue(self);const void*data=F(self+((u16)(u32)renderer>>16),Part17,part).address;u16 count=F(self,Part17,part).Size();func_0805E6E0(renderer,data,count,F(self,Panel17*,panel));}
#define PNLZ(z) (*(Panel17**)((self+(z))+0xAEC+i*4))
#define DrawActors(self) {int i;for(i=0;i<10;++i){if(i<=7){void*renderer=SceneContext_GetResourceQueue(self);const void*data=F(self,Part17,0xACC).address;const void*d2=data;u16 count=F(self,Part17,0xACC).Size();func_0805E6E0(renderer,d2,count,PNLZ(((u16)(u32)d2>>16)+((u16)(u32)renderer>>16)+((u16)(u32)i>>16)));}else{u8*actor=self+0x8A+(i-8)*64;PNLZ(((u16)((u32)self>>16)>>16))->x=F(actor,u16,0)>>8;PNLZ(((u8)(u32)self>>8))->y=F(actor,u16,2)>>8;PNLZ(((u16)i>>16))->priority=F(actor,u8,11);void*renderer=SceneContext_GetResourceQueue(self);const void*data=F(self,Part17,0xAA8).address;u16 count=F(self,Part17,0xAA8).Size();func_0805E6E0(renderer,data,count,PNLZ(((u8)i>>8)));}}}
struct Queue46{u32 a,b;virtual ~Queue46();virtual void F1();virtual void Push(void*);};
#define QueueFade(queue,FADE) (((Queue46*)(queue))->Push(FADE))
}
static inline void P46::NewDialog(u8*self){void*storage=C17::func_080005D4(4);Owners o;Reset46((void**)(self+0x718),func_08050A4C(storage,0,15,0,0,&o.a,&o.b));}
extern "C" void func_080B40D0(u8*self){using namespace P46;
 Reset46((void**)(self+0x718),0);NewDialog(self);
 func_08050BDC(F(self,void*,0x718),0);
 Tiles numbers,background,effects,unusedA,unusedB;
 numbers.Acquire(3);u32 numberTile=numbers.Value();background.Acquire(7);u32 backgroundTile=background.Value();effects.Acquire(3);u32 effectTile=effects.Value();Palette palette;
 i32 timer=121;F(self,u8,0xB33)=0;F(self,u8,0xB34)=0;F(self,u8,0xB3C)=1;F(self,u8,0xB3B)=0;
 func_080B5004(self);func_080BBCBC(self,palette);
 for(u32 i=0;i<2;++i){NewController17(self,0x784,0x91C+i*4);NewPanel17(self,0x924+i*4);C17::func_0805E5A4(F(self,Controller17*,0x91C+i*4),2);{F(self,Panel17*,0x924+i*4)->x=(F((u8*)self+((i)<<6),u16,0x8A)>>8)-9;F(self,Panel17*,0x924+i*4)->y=(F((u8*)self+((i)<<6),u16,0x8C)>>8)-32;}
  F(self,Panel17*,0x924+i*4)->tile=effectTile+i*4;Panel17*panel=F(self,Panel17*,0x924+i*4);panel->palette=PaletteValue(self);
  Refresh17(self,0x91C+i*4,0x92C+i*32);TileUpload(self,0x934+i*32,effectTile+i*4);PaletteUpload(self,0x93C+i*32);
 }
 F(self,u32,0xB48)=F(self,u32,0xB4C)=F(self,u32,0xB40)=F(self,u32,0xB44)=1;F(self,u32,0xB54)=F(self,u32,0xB50)=0;
 func_080BA6D0(self,backgroundTile);u32 started=0;
 while(F(self,u32,0xB14)==1){SceneContext_UpdateFrame(self);SceneContext_InputUpdateKeys(self);
  bool busy=F(F(self,void*,0x7A0),u32,0)!=0;if(!busy){
   u32 state=F(self,u32,0xB18);
   if(state==0||F(self,u8,0xB33)==1)timer=func_080B9CF8(self,timer);
   else if((u32)(state-1)<=1){i32 previous=func_08050AC0(F(self,void*,0x718));void*dialog=F(self,void*,0x718);void*input=SceneContext_GetInput(self);void*sprites=SceneContext_GetResourceQueue(self);void*display=SceneContext_GetDisplayRegs(self);void*queue=SceneContext_GetTaskQueue(self);void*events=SceneContext_GetEvents(self);u8*window=self+0x708;
    u32 result=func_08050AC8(dialog,input,sprites,display,queue,events,window);
    switch(result){case 0:if(F(self,u8,0xB34))F(self,u32,0xB14)=2;else func_08050AE8(F(self,void*,0x718));break;
    case 3:switch(previous){default:func_08050B00(F(self,void*,0x718));break;case 1:if(F(self,u32,0xB18)==1)func_08050B18(F(self,void*,0x718),(void*)0x081074C0);else if(F(self,u32,0xB18)==2)func_08050B18(F(self,void*,0x718),(void*)0x081074D8);break;
     case 4:case 5:if(!F(self,u8,0xB34))func_08050BBC(F(self,void*,0x718),(void*)0x0810752C,(void*)0x0810754C,(void*)0x0810755C,0,0,0);break;
     case 6:{void*current=F(self,void*,0x718);i32 choice=func_08050B7C(current);switch(choice){case 1:switch(F(self,i32,0xB18)){case 0:func_08050B18(F(self,void*,0x718),(void*)0x0810756C);break;case 1:func_08050B18(F(self,void*,0x718),(void*)0x08107588);break;case 2:func_08050B18(F(self,void*,0x718),(void*)0x081075A4);break;}func_08050B64(F(self,void*,0x718));timer=0;break;case 2:F(self,u8,0xB33)=1;break;}break;}
     }
    case 1:case 2:case 4:case 5:case 6:
     if(timer<120)++timer;if(timer==120){F(self,u32,0xB50)=1;timer=122;func_08050B70(F(self,void*,0x718));func_08050B18(F(self,void*,0x718),D_081075BC);func_08050B64(F(self,void*,0x718));}
     if((u32)(timer-122)<=89)++timer;if(timer==212){F(self,u32,0xB50)=0;timer=121;func_08050B70(F(self,void*,0x718));func_08050B00(F(self,void*,0x718));F(self,u8,0xB33)=0;F(self,u8,0xB34)=1;}break;
    }
   }
  }
  func_080BB320(self,backgroundTile);func_080B94F4(self);
  for(i32 i=0;i<2;++i){func_080B88F0(self,i,numberTile);u32 a=i*64;if(F(self+a,u8,0xAB)){F(self+((u16)(u32)self>>16),Panel17*,0x924+i*4)->x=(F(self+a,u16,0x8A)>>8)-9;F(self+((u8)(u32)self>>8),Panel17*,0x924+i*4)->y=(F(self+a,u16,0x8C)>>8)-32;
    if((i32)(func_0805E634(F(self+((u16)((u32)self>>16)>>16),void*,0x91C+i*4))<<30)<0){F(self,Bundle17,0x92C+i*32)=F(self+((u8)((u32)self>>8)>>8),Controller17*,0x91C+i*4)->GetFrame();{Vec*q=C17::SceneContext_GetTransferQueue(self);const void*data=F(self,Part17,0x934+i*32).address;const void*d2=data;u32 t=(i*4+effectTile);u32 count=F(self,Part17,0x934+i*32).Size();{Vec*_v=q;q=0;Upload17(_v,Elem((i32)d2,(MEM_VRAM + 0x10000)+t*32,count));}}PaletteUpload(self,0x93C+i*32);}DrawPartZ(self,0x92C+i*32,0x924+i*4);}}
  DrawActors(self);
  if(!started){void*fade=F(self,void*,0x7A0);u32 snd=0x889;ScreenFade_StartTowardZero((u8*)fade+12,snd,1,1);void*queue=SceneContext_GetTaskQueue(self);QueueFade(queue,F(self,void*,0x7A0));started=1;}
 }
 timer=100; timer=101; timer=102; timer=103; timer=104; timer=105; timer=106; timer=107; timer=108; timer=109; timer=110; timer=111; timer=112; timer=113; timer=114; timer=115; timer=116; timer=117; timer=118; timer=119; timer=120; timer=121; timer=122; timer=123; timer=124; timer=125; timer=126; timer=127; timer=128;
    }
