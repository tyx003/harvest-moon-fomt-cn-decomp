/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PaletteHandleSet_Init func_08007714
#define TilePaletteManager_PaletteHandleSet_Destroy func_0800771C
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define TilePaletteManager_TileHandleSet_Init func_08008364
#define TilePaletteManager_TileHandleSet_Destroy func_0800836C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008C40 func_08008C40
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
struct Size21{u16 w,h;};static inline Size21*MkSize21(Size21*p,u16 w,u16 h){p->w=w;p->h=h;return p;}
namespace B21 {extern "C" {
 void *func_080005D4(u32);void func_08000608(void*);
 u32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);Vec*SceneContext_GetTransferQueue(void*);
 void DmaTransfer_CopyMemoryDma3(const void*,u32,u32);void DmaTransfer_FillMemoryDma3(u32,void*,u32);
 void func_080C0EFC(void*);
 void func_0804E5C8(u32,void*,u32);
 void func_0804E98C(u32,u8*,u32);
 void func_0804E780(u32,void*,u32,u32,const u8*,u32,u32);
 void *func_080D314C(void*,const void*,u32);
}}
struct Sprite21 {u32 first,second;};
namespace B21 {extern "C" Sprite21 func_0804E8BC(i32,i32,u32,u32,u32,u32,u32);}
struct Part21 {const void*address;u16 count;u32 Size()const{return address?count:0;}};
struct Bundle21 {
 Part21 sprites,tiles,palette,other;
 Bundle21(const Bundle21&r){B21::func_080D314C(this,&r,sizeof(*this));}
};
struct Archive21 {virtual ~Archive21();virtual Part21 GetEntry(u32)const;virtual Bundle21 GetBundle(u32)const;};
struct Entry21 {u16 id,duration;};
struct Controller21 {
 Archive21*archive;Part21 sequence;u16 index,remaining;i16 step;u8 pending;
 Bundle21 GetFrame()const{Archive21*a=archive;void**vt=*(void***)a;u32 i=index*4;const u8*f=(const u8*)sequence.address;return ((Bundle21(*)(Archive21*,u32))vt[4])(a,*(const u16*)(f+i));}
};
namespace B21 {extern "C" {
 Controller21*func_0805E568(void*,void*,u32,u32);
 void func_0805E5A4(Controller21*,u32);
}}
struct Panel21 {
 i16 x,y;u16 palette,tile,priority;u32 effect;u8 flip,matrix;u32 mode;bool mosaic;
 static void*operator new(unsigned long n){return B21::func_080005D4(n);}
 Panel21():x(0),y(0),palette(0),tile(0),priority(0),effect(0),flip(0),matrix(0),mode(0),mosaic(false){}
};
typedef char PanelSize21[sizeof(Panel21)==28?1:-1];
typedef char ControllerSize21[sizeof(Controller21)==20?1:-1];
typedef char BundleSize21[sizeof(Bundle21)==32?1:-1];
static inline void Upload21(Vec*queue,const Elem&value){PushBack(queue,&value);}
struct TileHandle21 {
 void *owner;u32 id;
 u32 Value(){return B21::TilePaletteManager_TilePool_ResolveHandle(this,id);}
};
typedef char TileHandleSize21[sizeof(TileHandle21)==8?1:-1];
namespace B21 {extern "C" {
void TilePaletteManager_TileHandleSet_Init(void*),TilePaletteManager_TileHandleSet_Destroy(void*,i32),TilePaletteManager_PaletteHandleSet_Init(void*),TilePaletteManager_PaletteHandleSet_Destroy(void*,i32);
void *func_08050A4C(void*,i32,i32,i32,void*,void*,void*);void func_08050A98(void*,i32);
u32 func_08050AC0(void*),func_08050AC8(void*,void*,void*,void*,void*,void*,void*);void func_08050AE8(void*),func_08050B18(void*,const void*),func_08050B64(void*);
void *SceneContext_GetInput(void*),*SceneContext_GetResourceQueue(void*),*SceneContext_GetDisplayRegs(void*),*SceneContext_GetTaskQueue(void*),*SceneContext_GetEvents(void*);
void SoundManager_Unresolved_08008C40(void*,u32,u32),func_080C2788(void*),SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*);u32 SceneContext_InputGetRepeatKeys(void*);void SoundManager_PlaySongById(void*,u32);u32 func_080D3330(const u8*);
}}
struct ResourceOwner21 {void*value;ResourceOwner21(){B21::TilePaletteManager_TileHandleSet_Init(this);}~ResourceOwner21(){B21::TilePaletteManager_TileHandleSet_Destroy(this,2);}};
struct TileOwner21 {void*value;TileOwner21(){B21::TilePaletteManager_PaletteHandleSet_Init(this);}~TileOwner21(){B21::TilePaletteManager_PaletteHandleSet_Destroy(this,2);}};
namespace B21 {extern "C" {void func_080B0378(void*),func_080AF24C(void*);}}
#define ReplaceOwned21(OFF,VALUE) ({void*_val=(VALUE);void*_old=F(self,void*,OFF);if(_val!=_old)B21::func_08000608(_old);F(self,void*,OFF)=_val;})
#define NewController21(RES,SLOT) ({void*_st=B21::func_080005D4(20);Controller21*_c=B21::func_0805E568(_st,F(self,void*,RES),0,256);ReplaceOwned21(SLOT,_c);_c;})
#define NewPanel21(SLOT) ({Panel21*_p=new Panel21;ReplaceOwned21(SLOT,_p);_p;})
#define Tile21(H) (F(self,TileHandle21,H).Value())
#define Refresh21(C,B) (F(self,Bundle21,B)=F(self,Controller21*,C)->GetFrame())
#define UploadTilesV21(B,H,VRAM) {Vec*_q=B21::SceneContext_GetTransferQueue(self);const Part21&_part=F(self,Bundle21,B).tiles;const void*_src=_part.address;u32 _tile=Tile21(H);u32 _size=_part.Size();Upload21(_q,Elem((i32)_src,(VRAM)+_tile*32,_size));}
#define UploadPalette21(B,DEST) {Vec*_q=B21::SceneContext_GetTransferQueue(self);const Part21&_part=F(self,Bundle21,B).palette;const void*_a=_part.address;const void*_src;lbS##B:_src=_a;u32 _size=_part.Size();Vec*_v=_q;_q=0;Upload21(_v,Elem((i32)_src,DEST,_size));}
static inline void NewDialog21i(u8*self){void*old=F(self,void*,0x418);if(old)B21::func_08050A98(old,3);F(self,void*,0x418)=0;void*storage=B21::func_080005D4(4);ResourceOwner21 resource;TileOwner21 tiles;void*dialog=B21::func_08050A4C(storage,0,24,0,0,&resource,&tiles);old=F(self,void*,0x418);if(dialog!=old&&old)B21::func_08050A98(old,3);F(self,void*,0x418)=dialog;}
static inline void Reset21(void**slot,void*value){void*old=*slot;if(value!=old&&old)B21::func_08050A98(old,3);*slot=value;}
static inline void Reset21z(void**slot){void*old=*slot;if((void*)(((u32)(u16)(u32)slot)>>16)!=old&&old)B21::func_08050A98(old,3);*slot=(void*)(((u32)slot>>16)>>16);}
static inline void NewDialog21c(u8*self,void*storage,ResourceOwner21*resource){TileOwner21 tiles;Reset21((void**)(self+0x418),B21::func_08050A4C(storage,0,24,0,0,resource,&tiles));}
struct Owners21{ResourceOwner21 resource;TileOwner21 tiles;};
static inline void NewDialog21b(u8*self){void*storage=B21::func_080005D4(4);Owners21 o;Reset21((void**)(self+0x418),B21::func_08050A4C(storage,0,24,0,0,&o.resource,&o.tiles));}
#define NewDialog21() {Reset21z((void**)(self+0x418));NewDialog21b(self);}
#define DialogStep21() ({void*_d=F(self,void*,0x418);void*_in=B21::SceneContext_GetInput(self);void*_sp=B21::SceneContext_GetResourceQueue(self);void*_di=B21::SceneContext_GetDisplayRegs(self);void*_qu=B21::SceneContext_GetTaskQueue(self);void*_ev=B21::SceneContext_GetEvents(self);u8*_w=self+0x810;B21::func_08050AC8(_d,_in,_sp,_di,_qu,_ev,_w);})
struct Slot21{u8 pad[0x110];u8 buf[0x104];void Clear(){Size21 s;B21::func_0804E5C8(*(u32*)MkSize21(&s,4,2),buf,0);}void Print(u32 x,const u8*text,u32 pal){lblP:Size21 s;B21::func_0804E780(*(u32*)MkSize21(&s,4,2),buf,x,0,text,0,pal);}};
#define Clear21(INDEX) {u8*_p=(u8*)((u32)(INDEX)*0x104+(u32)self);Size21 _s;u32 _sz=*(u32*)MkSize21(&_s,4,2);_p+=0x110;B21::func_0804E5C8(_sz,_p,0);}
#define Print21(INDEX,X,TEXT,PAL) {u8*_p=(u8*)((u32)(INDEX)*0x104+(u32)self);Size21 _s;u32 _sz=*(u32*)MkSize21(&_s,4,2);_p+=0x110;B21::func_0804E780(_sz,_p,X,0,TEXT,0,PAL);}
#define Print21p(INDEX,X,TEXT,PAL,PV) {u8*_p=(u8*)((u32)(INDEX)*0x104+(u32)self);PAL=PV;Size21 _s;u32 _sz=*(u32*)MkSize21(&_s,4,2);_p+=0x110;B21::func_0804E780(_sz,_p,X,0,TEXT,0,PAL);}
#define DrawNumberText21(INDEX,TEXT) {Size21 s2;Clear21(INDEX);u32 pal;if((INDEX)!=1){u32 x=32-B21::func_080D3330((TEXT))*8;Print21p(INDEX,x,TEXT,pal,5);}else{u32 x=32-B21::func_080D3330((TEXT))*8;u32 pal7=7;B21::func_0804E780(*(u32*)MkSize21(&s2,4,2),self+0x214,x,0,(TEXT),0,pal7);}Vec*queue=B21::SceneContext_GetTransferQueue(self);u8*buffer=(self+(INDEX)*0x104)+0x110;u32 _t=Tile21(0x8d0);u32 tile=(INDEX)*8+_t;{Vec*_v=queue;queue=0;Upload21(_v,Elem((i32)buffer,(MEM_VRAM + 0x10000)+tile*32,256));}}
#define DrawNumberText21m(INDEX,TEXT) {Size21 s2;Clear21(INDEX);u32 pal;if((INDEX)!=1){u32 x=32-B21::func_080D3330((TEXT))*8;Print21p(INDEX,x,TEXT,pal,5);}else{u32 x=32-B21::func_080D3330((TEXT))*8;u32 pal7=7;pal=pal7;B21::func_0804E780(*(u32*)MkSize21(&s2,4,2),self+0x214,x,0,(TEXT),0,pal7);}Vec*queue=B21::SceneContext_GetTransferQueue(self);u8*buffer=(self+(INDEX)*0x104)+0x110;u32 _t=Tile21(0x8d0);u32 tile=(INDEX)*8+_t;{Vec*_v=queue;queue=0;Upload21(_v,Elem((i32)buffer,(MEM_VRAM + 0x10000)+tile*32,256));}}
#define DrawNumberText21c(INDEX,TEXT) {Size21 s2;Clear21(INDEX);u32 pal;if((INDEX)!=1){u32 x=32-B21::func_080D3330((TEXT))*8;Print21p(INDEX,x,TEXT,pal,5);}else{u32 x=32-B21::func_080D3330((TEXT))*8;pal=7;B21::func_0804E780(*(u32*)MkSize21(&s2,4,2),self+0x214,x,0,(TEXT),0,pal);}Vec*queue=B21::SceneContext_GetTransferQueue(self);u8*buffer=(self+(INDEX)*0x104)+0x110;u32 _t=Tile21(0x8d0);u32 tile=(INDEX)*8+_t;u32 _n=256;{Vec*_v=queue;queue=0;Upload21(_v,Elem((i32)buffer,(MEM_VRAM + 0x10000)+tile*32,_n));}}
#define DrawNumber21c(INDEX,NUMBER,TEXT) {B21::func_0804E98C(NUMBER,TEXT,0);DrawNumberText21c(INDEX,TEXT);}
#define DrawNumber21(INDEX,NUMBER,TEXT) {B21::func_0804E98C(NUMBER,TEXT,0);DrawNumberText21m(INDEX,TEXT);}
struct A848{u8 p[0x848];u32 v[5];};struct A85C{u8 p[0x85C];u32 v[5];};struct A91A{u8 p[0x91A];u8 v[5];};struct A91F{u8 p[0x91F];u8 v[5];};
struct V3{i32 v[3];V3(u8*s){v[0]=s[0x90c];v[1]=s[0x90d];v[2]=F(s,i32,0x910);}V3(){}void Set(u32 k,i32 x){v[k]=x;}};
static inline void SetDisp21(u8*self){u16 disp;u16*regs=(u16*)B21::SceneContext_GetDisplayRegs(self);u16*pd=&disp;*regs=*pd=0x1740;}
static inline void SetDisp21b(u8*self){u16*regs=(u16*)B21::SceneContext_GetDisplayRegs(self);u16 disp;u16*pd=&disp;*pd=0x1740;*regs=*pd;}
extern "C" void func_080B1B48(u8*self){i32 i=0;F(self,u32,0x844)=i;F(self,u8,0x929)=1;
for(;i<=4;++i){if(((A848*)self)->v[i]!=5){((A848*)self)->v[i]=0;((A91A*)self)->v[i]=1;}((A85C*)self)->v[i]=0;((A91F*)self)->v[i]=1;}
self[0x90c]-=5;F(self,i32,0x910)=self[0x90c]-self[0x90d];if(F(self,i32,0x910)<0)F(self,i32,0x910)=0;if(self[0x90c]>99)self[0x90c]=99;if(self[0x90d]>99)self[0x90d]=99;if(F(self,i32,0x910)>99)F(self,i32,0x910)=99;
i32 targetData[3],snapshotData[3];{V3 sv;sv.Set(0,self[0x90c]);sv.Set(1,self[0x90d]);sv.Set(2,F(self,i32,0x910));B21::func_080D314C(snapshotData,&sv,12);}B21::func_080D314C(targetData,snapshotData,12);i32 incrementDelay=((u32)self>>16)>>16;SetDisp21(self);NewDialog21();DialogStep21();
u8 text[8];B21::func_0804E98C(0,text,0);for(i=0;i<=2;++i){DrawNumberText21(i,text);B21::DmaTransfer_FillMemoryDma3(0,self+0x448+i*8,8);if(i!=2)F(self,Sprite21,0x448+i*8)=B21::func_0804E8BC(120,109+i*16,Tile21(0x8d0)+i*8,2,0,2,1);else F(self,Sprite21,0x458)=B21::func_0804E8BC(184,141,Tile21(0x8d0)+16,2,0,2,1);}
NewController21(0x42c,0x460);NewPanel21(0x464);B21::func_0805E5A4(F(self,Controller21*,0x460),1);F(self,Panel21*,0x464)->x=112;F(self,Panel21*,0x464)->y=117;Panel21*panel=F(self,Panel21*,0x464);panel->tile=Tile21(0x8d0)+36;F(self,Panel21*,0x464)->palette=9;F(self,Panel21*,0x464)->mosaic=true;Refresh21(0x460,0x468);UploadTilesV21(0x468,0x8d0,(MEM_VRAM + 0x10480));UploadPalette21(0x468,(MEM_PALETTE + 0x320));
NewController21(0x430,0x488);NewPanel21(0x48c);B21::func_0805E5A4(F(self,Controller21*,0x488),0);F(self,Panel21*,0x48c)->x=104;F(self,Panel21*,0x48c)->y=125;panel=F(self,Panel21*,0x48c);panel->tile=Tile21(0x8d0)+40;F(self,Panel21*,0x48c)->palette=11;F(self,Panel21*,0x48c)->mosaic=true;Refresh21(0x488,0x490);UploadTilesV21(0x490,0x8d0,(MEM_VRAM + 0x10500));UploadPalette21(0x490,(MEM_PALETTE + 0x360));
if(F(self,i32,0x910)<self[0x90e])NewController21(0x438,0x7e4);else{NewController21(0x434,0x7e4);self[0x92c]=1;}NewPanel21(0x7e8);B21::func_0805E5A4(F(self,Controller21*,0x7e4),0);F(self,Panel21*,0x7e8)->x=64;F(self,Panel21*,0x7e8)->y=64;panel=F(self,Panel21*,0x7e8);panel->tile=Tile21(0x8d8);F(self,Panel21*,0x7e8)->palette=12;F(self,Panel21*,0x7e8)->mosaic=true;Refresh21(0x7e4,0x7ec);UploadTilesV21(0x7ec,0x8d8,(MEM_VRAM + 0x10000));UploadPalette21(0x7ec,(MEM_PALETTE + 0x380));
B21::func_080B0378(self);B21::SoundManager_Unresolved_08008C40(self+0x80c,0xcd,0xffff);B21::func_080AF24C(self);i32 initialDelay=0,resultDelay=0;i32 shown[3];for(i32 j=0;j<3;++j)shown[j]=0;i32 current=0;
while(F(self,u32,0x838)==4){B21::SceneContext_UpdateFrame(self);B21::SceneContext_InputUpdateKeys(self);if(F(self,u32,0x840)==0){if(++initialDelay==120){initialDelay=0;F(self,u32,0x840)=1;}}
else{u32 keys=B21::SceneContext_InputGetRepeatKeys(self);u32 previous=B21::func_08050AC0(F(self,void*,0x418));u32 dialog=DialogStep21();switch(dialog){case 0:B21::func_08050AE8(F(self,void*,0x418));break;case 1:case 2:case 4:case 5:case 6:break;case 3:if(previous==1){B21::func_08050B18(F(self,void*,0x418),(void*)0x0810734C);B21::func_08050B64(F(self,void*,0x418));self[0x92a]=previous;}break;}
switch(F(self,i32,0x840)){case 1:if(self[0x92a]){if(++incrementDelay==20){incrementDelay=0;++shown[current];B21::SoundManager_PlaySongById(self+0x814,0xa6);DrawNumber21c(current,shown[current],text);}if(shown[current]==targetData[current])++current;if(keys&9){for(i=0;i<=2;++i){shown[i]=targetData[i];DrawNumber21(i,shown[i],text);}}if(shown[0]==targetData[0]&&shown[1]==targetData[1]&&shown[2]==targetData[2])F(self,u32,0x840)=2;}break;
case 2:if(++resultDelay==60){self[0x92b]=1;if(!self[0x92c])B21::SoundManager_PlaySongById(self+0x814,0xb7);else B21::SoundManager_PlaySongById(self+0x814,0xb6);}if(resultDelay==240){resultDelay=0;F(self,u32,0x840)=3;}break;
case 3:++resultDelay;if((keys&9)||resultDelay==600)F(self,u32,0x838)=5;break;}}
B21::func_080AF24C(self);
} current=100; current=101; current=102; current=103; current=104; current=105; current=106; current=107; current=108; current=109; current=110; current=111; current=112; current=113; current=114; current=115; current=116; current=117; current=118; current=119; current=120; current=121; current=122; current=123; current=124; current=125; current=126; current=127; current=128; current=129; current=130; current=131; current=132; current=133; current=134; current=135; current=136; current=137; current=138; current=139; current=140; current=141; current=142; current=143; current=144; current=145; current=146; current=147;
    }
