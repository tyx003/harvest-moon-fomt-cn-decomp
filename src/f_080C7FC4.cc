/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#define SceneContext_GetTransferQueue func_08008918
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetEvents func_08008954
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
 i32 a,b,c,d;
};
}
template<class T> struct NativeAllocatorLayout {
 T*allocate(u32)const;
 void deallocate(T*,u32)const;
};
template<class T> struct NativeAllocProxy:NativeAllocatorLayout<T> {T*data;};
template<class T> struct NativeVectorBase {T*begin;T*end;NativeAllocProxy<T>storage;};
struct Vec:NativeVectorBase<Elem> {};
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
    new_finish = UCopy(v->begin, pos, new_finish);
    if (n == 1) {
        if (new_finish != 0) { *new_finish = *x; }
        new_finish++;
    } else {
        new_finish = UFillN(n, new_finish, x);
    }
    { Elem *l = v->end; Destroy(v->begin, l); }
    Deallocate(v->begin);
    { Elem *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->storage.data = ec; }
}

static inline void PushBack(Vec *v, const Elem *x) {
    if (v->end != v->storage.data) {
        if (v->end != 0) { *v->end = *x; }
        v->end++;
    } else {
        FillInsert(v, v->end, 1, x);
    }
}
}

#define F(p,T,o) (*(T*)((u8*)(p)+(o)))
namespace C85 {extern "C" {
 void *func_080005D4(u32);void func_08000608(void*);
 u32 TilePaletteManager_TilePool_ResolveHandle(void*,u32);u32 TilePaletteManager_PalettePool_HandleToIndex(void*,u32);Vec*SceneContext_GetTransferQueue(void*);
 void DmaTransfer_CopyMemoryDma3(const void*,void*,u32);void DmaTransfer_FillMemoryDma3(u32,void*,u32);
 u16 *SceneContext_GetDisplayRegs(void*);void *SceneContext_GetEvents(void*);
 void func_080510AC(void*,i32,i32,i32,i32,i32,i32);
 void func_08050AE8(void*);
 void func_0804E81C(void*,u32,u32,u32,u32,u32);
 void func_080C7F74(void*);
 void func_0800050C(u32);u16 func_08000540(u32,u32);
 void func_08075A48(void*,i32);
}}
struct Entry60 {u16 id,duration;}; struct Part60 {const void*address;u16 count;u32 Size()const{return address?count:0;}const Entry60&At(u32 i)const{return ((const Entry60*)address)[i];}};
struct Bundle60 {
 Part60 sprites,tiles,palette,other;
};
struct Archive60 {virtual ~Archive60();virtual Part60 GetEntry(u32)const;virtual Bundle60 GetBundle(u32)const;};
struct Controller60 {
 Archive60*archive;Part60 sequence;u16 index,remaining;i16 step;u8 pending;
 Bundle60 GetFrame()const{return archive->GetBundle(sequence.At(index).id);}
};
struct Size60 {u16 w,h;Size60(u16 a,u16 b):w(a),h(b){}};
namespace C85 {extern "C" {
void func_0804E5C8(Size60,void*,u32);
void func_0804E780(Size60,void*,u32,u32,const u8*,u32,u32);
void func_0804E3D4(Size60,void*,u32,u32,u32,u32,u32);
}}
struct Row64 {u8 b[64];};
struct RowVec {Row64*begin;Row64*end;Row64*unused;Row64*cap;
 ~RowVec(){{Row64*l=end;for(Row64*f=begin;f!=l;f++){}}if(begin)func_080CFAE4(begin);}};
struct Member40 {u8 b[36];~Member40(){C85::func_08075A48(this,2);}};
struct TilePool {
 u8 pad[24];RowVec rows;Member40 member;
 TilePool(int,int,int,unsigned);
 void *operator new(unsigned long n){return C85::func_080005D4(n);}
 void operator delete(void*p){C85::func_08000608(p);}
};
extern "C" const u16 D_081189DE[];
struct Blk3{u8 q[3];} __attribute__((packed));
template<int X> struct C16{};
struct R16 {u16 v;Blk3 e[0];template<int X> R16(C16<X>){*(u16*)&v=X;}} __attribute__((packed,aligned(2)));
/* Wrapper keeps the glyph call argument shape; required for the compiler spill-slot order. */
static inline void Glyph(Size60 s,u8*d,u32 z,u32 a,u32 ch,u32 b,u32 c){C85::func_0804E3D4(s,d,z,a,ch,b,c);}
#define SetReg16(r,x) (*(R16*)(r)=R16(C16<x>()))
struct D16 {u16 v;Blk3 e[0];template<int X> D16(C16<X>):e(){*(u16*)&v=X;}} __attribute__((packed,aligned(2)));
#define SetDisp16(r,x) ({D16*_d=(D16*)(r);D16 _t=D16(C16<x>());z=0;*_d=_t;})
static inline Elem *MakeUp(Elem *e,i32 a,i32 b,i32 c){DmaTransfer_BuildCopyDescriptor(e,a,b,c);return e;}
static inline void PushC(Vec*v0,i32 p,u32 val,u32 n,i32 base){Elem e;Vec*v=v0;PushBack(v,MakeUp(&e,p,(val<<5)+base,n));}
static inline void PushE(Vec*v0,const Part60*t,u32 val,i32 base){Elem r;Vec*v=v0;i32 data=(i32)t->address;PushBack(v,MakeUp(&r,data,(val<<5)+base,t->Size()));}
#define GETFRAME(c) ((c).archive->GetBundle((c).sequence.At((c).index).id))
#define MAKEN(b) (n=b.palette.Size(),MakeUp(&e,data,(val<<5)+(MEM_PALETTE + 0x200),n))
#define MAKEN2 (MakeUp(&e,data,(val<<5)+(MEM_PALETTE + 0x200),n))
#define TILE(sl) C85::TilePaletteManager_TilePool_ResolveHandle((sl),F(sl,u32,4))
#define TILEB(sl) C85::TilePaletteManager_PalettePool_HandleToIndex((sl),F(sl,u32,4))

extern "C" void func_080C7FC4(u8*const self){u32 z;u32 one;
 SetReg16(C85::SceneContext_GetDisplayRegs(self)+4,0x1C40);
 SetReg16(C85::SceneContext_GetDisplayRegs(self)+5,0x1D42);
 SetReg16(C85::SceneContext_GetDisplayRegs(self)+6,0x3E41);
 SetReg16(C85::SceneContext_GetDisplayRegs(self)+7,0x1F40);
 C85::DmaTransfer_FillMemoryDma3(0xFFFFFFFF,(void*)(MEM_VRAM + 0xE800),0x800);
 C85::DmaTransfer_FillMemoryDma3(0xFFFFFFFF,(void*)(MEM_VRAM + 0xF000),0x800);
 C85::DmaTransfer_FillMemoryDma3(0xFFFFFFFF,(void*)(MEM_VRAM + 0xF800),0x800);
 C85::DmaTransfer_FillMemoryDma3(0,(void*)MEM_VRAM,0x8000);
 SetDisp16(C85::SceneContext_GetDisplayRegs(self)+0,0x1E40);
 C85::DmaTransfer_CopyMemoryDma3(*(void**)0x080F97CC,(void*)MEM_VRAM,*(u32*)0x080F97D0);
 C85::DmaTransfer_FillMemoryDma3(0x00030003,(void*)(MEM_VRAM + 0xF000),0x800);
 C85::func_080510AC((void*)(MEM_VRAM + 0xF000),0,0,30,3,z,z);
 C85::DmaTransfer_CopyMemoryDma3(*(void**)0x080F97D4,(void*)MEM_PALETTE,32);
 C85::DmaTransfer_FillMemoryDma3(0x03FF03FF,(void*)(MEM_VRAM + 0xE800),0x800);
 SetReg16(C85::SceneContext_GetDisplayRegs(self)+15,0x1EB);
 u8 pad4[4];u8 buf[128];Elem e;
 {
  i32 i=0;
  do{
   Glyph(Size60(2,2),buf,0,0,D_081189DE[i],0,1);
   C85::DmaTransfer_CopyMemoryDma3(buf,(u8*)(MEM_VRAM + 0x1400)+i*128,128);
   i++;
  }while(i<=9);
 }
 C85::func_08050AE8(self+0x348);
 C85::func_0804E5C8(Size60(2,2),self+0x454,0);
 {const u8*d=(const u8*)0x081189F4;one=1;C85::func_0804E780(Size60(2,2),self+0x454,0,0,d,0,one);}
 {Vec*v=C85::SceneContext_GetTransferQueue(self);PushBack(v,MakeUp(&e,(i32)(self+0x454),(MEM_VRAM + 0x400),128));}
 C85::func_0804E81C((void*)(MEM_VRAM + 0xFFB4),32,2,2,0,32);
 C85::func_080C7F74(self);
 {Vec*v0=C85::SceneContext_GetTransferQueue(self);u8*sl=self+0x354;u32 val=TILE(sl);Vec*v=v0;i32 data=0x084D8F38;PushBack(v,MakeUp(&e,data,(val<<5)+(MEM_VRAM + 0x10000),128));}
 {Vec*v0=C85::SceneContext_GetTransferQueue(self);u8*sl=self+0x35C;u32 val=TILEB(sl);Vec*v=v0;i32 data=0x084D8FB8;PushBack(v,MakeUp(&e,data,(val<<5)+(MEM_PALETTE + 0x200),32));}
 {
  TilePool *t=new TilePool(100,(int)C85::SceneContext_GetEvents(self),(int)C85::SceneContext_GetDisplayRegs(self),(MEM_VRAM + 0xE800));
  TilePool **slot=(TilePool**)(self+28);
  TilePool *n=t;
  TilePool *o=*slot;
  if(n!=o&&o){o->~TilePool();C85::func_08000608(o);}
  *slot=n;
 }
 C85::SceneContext_GetDisplayRegs(self)[2]|=0x20;
 C85::SceneContext_GetDisplayRegs(self)[2]|=0x1700;
 C85::func_0800050C(4);
 F(self,u16,0x434)=C85::func_08000540(0,4);
 F(self,u16,0x564)=232;
 F(self,u16,0x566)=24;
 F(self,u16,0x59C)=232;
 F(self,u16,0x59E)=96;
 Bundle60 b1=F(self,Controller60,0x64C).GetFrame();
 {Vec*v0=C85::SceneContext_GetTransferQueue(self);const Part60*t=&b1.palette;i32 data=(i32)t->address;u8*sl=self+0x36C;u32 val=TILEB(sl);u32 n=t->Size();Vec*v=v0;PushBack(v,MAKEN2);}
 Bundle60 b2=F(self,Controller60,0x568).GetFrame();
 {Vec*v0=C85::SceneContext_GetTransferQueue(self);const Part60*t=&b2.palette;i32 data=(i32)t->address;u8*sl=self+0x384;u32 val=TILEB(sl);u32 n=t->Size();Vec*v=v0;PushBack(v,MAKEN2);}
 Bundle60 b3=F(self,Controller60,0x5D8).GetFrame();
 {Vec*v0=C85::SceneContext_GetTransferQueue(self);const Part60*t=&b3.palette;i32 data=(i32)t->address;u8*sl=self+0x39C;u32 val=TILEB(sl);u32 n=t->Size();Vec*v=v0;PushBack(v,MAKEN2);}
 one=100; one=101; one=102; one=103; one=104; one=105; one=106; one=107; one=108; one=109; one=110; one=111; one=112; one=113; one=114; one=115; one=116; one=117; one=118; one=119; one=120; one=121; one=122; one=123; one=124; one=125; one=126; one=127; one=128; one=129; one=130; one=131; one=132; one=133; one=134; one=135; one=136; one=137; one=138; one=139; one=140; one=141; one=142; one=143; one=144; one=145; one=146; one=147; one=148; one=149; one=150; one=151; one=152; one=153; one=154; one=155; one=156; one=157; one=158; one=159; one=160;
    }
