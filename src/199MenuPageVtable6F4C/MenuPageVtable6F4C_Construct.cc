/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void SceneContext_GetTransferQueue();
void SceneContext_GetTransferQueue();
void SceneContext_GetTransferQueue();
void SceneContext_GetTransferQueue();
inline void *operator new(unsigned long, void *p) { return p; }
inline void operator delete(void *, void *) {}
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
struct Elem70;
extern "C" void *func_080CFA7C(u32);
extern "C" void func_080CFAE4(void *);
extern "C" void *func_080D3378(u32);
struct Elem70 {i16 row;u32 a,b,c;};
template<class T> struct Alloc {
 typedef T value_type;typedef T*pointer;typedef const T*const_pointer;typedef T&reference;typedef const T&const_reference;typedef unsigned long size_type;typedef long difference_type;
 T* allocate(size_type n,const void * =0);
 void deallocate(T*p,size_type){if(p)func_080CFAE4(p);}
};
static inline void* bytesAllocate(u32 n){void*p=func_080CFA7C(n);if(!p)p=func_080D3378(n);return p;}
template<class T> inline T* Alloc<T>::allocate(size_type n,const void*) {return n!=0 ? (T*)bytesAllocate(n*sizeof(T)) : 0;}
template<class T> inline Alloc<T>& __stl_alloc_rebind(Alloc<T>&a,const T*){return a;}
template<class T> inline Alloc<T> __stl_alloc_create(const Alloc<T>&a,const T*){return a;}
typedef struct { Elem70 *begin; Elem70 *end; i32 pad; Elem70 *cap; } Vec70;
static inline const u32 *Max(const u32 *a, const u32 *b) { if (*a < *b) { return b; } return a; }
static inline void *Allocate(u32 bytes) { void *p = func_080CFA7C(bytes); if (p == 0) { p = func_080D3378(bytes); } return p; }
static inline Elem70 *AllocElems(u32 n) { return n != 0 ? (Elem70 *)Allocate(n * sizeof(Elem70)) : 0; }
static inline Elem70 *UCopy(Elem70 *first, Elem70 *last, Elem70 *result) { for (; first != last; first++, result++) { if (result != 0) { *result = *first; } } return result; }
static inline Elem70 *UFillN(u32 n, Elem70 *first, const Elem70 *x) { for (; n != 0; n--, first++) { if (first != 0) { *first = *x; } } return first; }
static inline void Destroy(Elem70 *first, Elem70 *last) { for (; first != last; first++) { } }
static inline void Deallocate(Elem70 *p) { if (p != 0) { Alloc<Elem70>().deallocate(p, 0); } }
static inline void FillInsert(Vec70 *v, Elem70 *pos, u32 n, const Elem70 *x) { u32 old_size = v->end - v->begin; u32 len = old_size + *Max(&old_size, &n); Elem70 *new_start = AllocElems(len); Elem70 *new_finish; new_finish = new_start; new_finish = UCopy(v->begin, pos, new_finish); if (n == 1) { if (new_finish != 0) { *new_finish = *x; } new_finish++; } else { new_finish = UFillN(n, new_finish, x); } { Elem70 *l = v->end; Destroy(v->begin, l); } Deallocate(v->begin); { Elem70 *ec = new_start + len; v->begin = new_start; v->end = new_finish; v->cap = ec; } }
static inline void PushBack(Vec70 *v, const Elem70 *x) { if (v->end != v->cap) { if (v->end != 0) { *v->end = *x; } v->end++; } else { FillInsert(v, v->end, 1, x); } }


#define F(p,t,o) (*(t*)((u8*)(p)+(o)))
struct Dimensions70 {i16 x,y;Dimensions70(){}Dimensions70(u32 a,u32 b):x(a),y(b){}};
struct Item70 {u32 v;};
static inline Dimensions70 *InitSize(Dimensions70 *p,u16 x,u16 y){p->x=x;p->y=y;return p;}
namespace N70 {extern "C" {
void*func_08070880(void*,void*,void*,i32,const void*);Vec70*SceneContext_GetTransferQueue(void*);void func_0804E718(u32,void*,i32,i32,const void*);
void func_0804E81C(void*,u16,u32,u32,u16,i32);void func_0804EB50(u32,void*,i32,i32,i32);void func_08075A80(void*,i16);
void*func_0805E410(void*,const void*);u8 func_0800B104(void*,i32);u32 func_0800B120(void*,i32);
void func_0800E0D8(Item70*,i32);u16 func_0800E1F4(Item70*);const char*func_0800E1A0(Item70*);
u32 func_080D3330(const char*);void*func_080D314C(void*,const void*,u32);char*func_080D32E0(char*,const char*);
extern u32 D_080E6F4C[],D_080E4E68[];extern u8 D_080FB764[],D_080FB76C[],D_083ED9FC[];
}}
template<u32 N>struct FixedStr70 {
 char data[N+1];void Clear(){data[0]=0;}
 FixedStr70&operator=(const FixedStr70&r){N70::func_080D32E0(data,r.data);return *this;}
 FixedStr70&operator=(const char*s){u32 len=N70::func_080D3330(s);if(len>N)len=N;N70::func_080D314C(data,s,len);data[len]=0;return *this;}
};
struct NameRow70 {i16 row;FixedStr70<28> text;u32 bank;u8 flag;};
struct IconRow70 {i16 row;i32 x;const void*graphic;const void*palette;~IconRow70(){}IconRow70(){}};
struct NameUpload70 {i16 row;const void*source;u32 destination,bytes;~NameUpload70(){}NameUpload70(){}};
struct Part70 {const void*address;u16 count;};struct Bundle70 {Part70 sprites,tiles,palette,other;};
struct Resource70;
struct ResourceTable70 {void*destructors[3];Part70(*GetEntry)(const Resource70*,u32);Bundle70(*GetBundle)(const Resource70*,u32);};
struct Resource70 {
 ResourceTable70*table;const void*entries;const void*descriptions;const void*parts;const void*bundles;const void*otherBundles;const void*names;const void*otherParts;u16 entriesCount,descriptionCount,partCount,bundleCount,otherBundleCount,nameCount,otherPartCount;
~Resource70(){table=(ResourceTable70*)N70::D_080E4E68;}
};
static inline u16*Row70(u16*map,i32 r){return map+r*32;}
static inline u16*Col70(u16*p,i32 c){return p+c;}
#define TP70(view,r,c) Col70(Row70(F(view,u16*,24),r),c)
static inline void Tiles70(u16*dst,u16 tile,u32 width){N70::func_0804E81C(dst,tile,width,2,0,32);}
static inline void Number70(void*view,i32 r,i32 c,u32 number){N70::func_0804EB50(number,TP70(view,r,c-1),288,0,32);}
static inline Bundle70 Icon70(const Resource70*res,u32 icon){ResourceTable70*t=res->table;return t->GetBundle(res,*(const u16*)t->GetEntry(res,icon).address);}
struct BH70{Bundle70 b;static void *operator new(unsigned long,void*p){return p;}BH70(const Resource70*r,u32 icon):b(Icon70(r,icon)){}};
static inline void Xfer70(Elem70*e,u8*src,u32 dst,u32 size){DmaTransfer_BuildCopyDescriptor(e,(i32)src,dst,size);}
static inline const void*Addr70(const Part70&p){return p.address;}
extern "C" void*func_08070A40(u8*self,void*owner,void*state){
 Elem70 rec;Resource70 archive;Bundle70 bundle;NameRow70 line;Elem70 command;Dimensions70 size;
 void*view;i32 row;u32 count;i32 id,item;
 N70::func_08070880(self,owner,state,0x1A0,N70::D_080FB764);F(self,u32*,0x5B4)=N70::D_080E6F4C;
 {const void*txt=N70::D_080FB76C;u8*buf;{u32 sz=*(u32*)InitSize(&size,2,2);N70::func_0804E718(sz,self+0x427C,0,0,txt);}buf=self+0x427C;
 {Vec70*q;{Vec70*result=N70::SceneContext_GetTransferQueue(F(self,void*,0));u32 sz=128;q=result;Xfer70(&rec,buf,(MEM_VRAM + 0x700),sz);PushBack(q,&rec);}}}
 N70::func_0805E410(&archive,N70::D_083ED9FC);view=F(self,void*,4);row=4;count=0;
 for(id=0;id<=102;++id){item=id;if(!N70::func_0800B104((u8*)F(self,void*,0x58C)+84,item))continue;
  {Item70 it;
  rec.row=row*8;rec.a=8;
  N70::func_0800E0D8(&it,id);{u16 icon=N70::func_0800E1F4(&it);
  new(&bundle) BH70(&archive,icon);}
  rec.b=(u32)Addr70(bundle.tiles);rec.c=(u32)Addr70(bundle.palette);PushBack(&F(self,Vec70,0x594),&rec);
  line.row=-1;line.text.Clear();line.bank=0;line.flag=0;line.row=row*8;
  {Item70 it2;N70::func_0800E0D8(&it2,item);line.text=N70::func_0800E1A0(&it2);}
  {u32 bank=count&7;line.bank=bank;F(self,NameRow70,0x5B8+count*44)=line;
  command.row=row*8;command.a=(u32)((u8*)(bank*0x504+(u32)self)+0x1A5C);
  {u32 tile=bank*40+384;Tiles70(TP70(view,row,4),tile,20);
  command.b=MEM_VRAM+tile*32;}}command.c=1280;PushBack(&F(self,Vec70,0x5A4),&command);
  {i32 middle=row+2;u32 number=0;if(N70::func_0800B104((u8*)F(self,void*,0x58C)+84,item))number=N70::func_0800B120((u8*)F(self,void*,0x58C)+84,item);
  Number70(view,middle,26,number);Tiles70(TP70(view,middle,26),56,2);}
  row+=4;++count;}
 }
 N70::func_08075A80(F(self,void*,4),(i16)(row*8));
  count=100; count=101; count=102; count=103; count=104; count=105; count=106; count=107; count=108; count=109; count=110; count=111; count=112; count=113; count=114; count=115; count=116; count=117; count=118; count=119; count=120; count=121; count=122; count=123; count=124;
    return self;
}
