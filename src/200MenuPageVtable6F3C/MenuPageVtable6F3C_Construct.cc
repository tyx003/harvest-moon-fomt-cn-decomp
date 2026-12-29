/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetTransferQueue func_08008918
#define DmaTransfer_BuildCopyDescriptor func_08008F14
#include "prelude.h"
#include "gbaio.h"
void SceneContext_GetTransferQueue();
void SceneContext_GetTransferQueue();
void SceneContext_GetTransferQueue();
void SceneContext_GetTransferQueue();
#include <new>
#include <vector.h>
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
extern "C" void *func_080CFA7C(u32);
extern "C" void func_080CFAE4(void *);
extern "C" void *func_080D3378(u32);
struct Elem {
 Elem(i32 source,i32 destination,i32 size) { DmaTransfer_BuildCopyDescriptor(this,source,destination,size); }
 ~Elem(){}
 i32 a,b,c,d;
};
template<class T> struct Alloc {
 typedef T value_type;typedef T*pointer;typedef const T*const_pointer;typedef T&reference;typedef const T&const_reference;typedef unsigned long size_type;typedef long difference_type;
 T* allocate(size_type n,const void * =0);
 void deallocate(T*p,size_type){if(p)func_080CFAE4(p);}
};
static inline void* bytesAllocate(u32 n){void*p=func_080CFA7C(n);if(!p)p=func_080D3378(n);return p;}
template<class T> inline T* Alloc<T>::allocate(size_type n,const void*) {return n!=0 ? (T*)bytesAllocate(n*sizeof(T)) : 0;}
template<class T> inline Alloc<T>& __stl_alloc_rebind(Alloc<T>&a,const T*){return a;}
template<class T> inline Alloc<T> __stl_alloc_create(const Alloc<T>&a,const T*){return a;}
typedef vector<Elem,Alloc<Elem> > Vec;
template<class T> static inline void PushBack(vector<T,Alloc<T> > *v, const T *x) { v->push_back(*x); }
template<class T> struct Vector { typedef vector<T,Alloc<T> > type; };

#define F(p,t,o) (*(t*)((u8*)(p)+(o)))
struct Dimensions713 {i16 x,y;Dimensions713(u32 a,u32 b):x(a),y(b){}};
namespace N713 {extern "C" {
void*func_08070880(void*,void*,void*,i32,const void*);Vec*SceneContext_GetTransferQueue(void*);void func_0804E718(Dimensions713,void*,i32,i32,const void*);
void func_0804E81C(void*,u16,u32,u32,u16,i32);void func_0804EB50(u32,void*,i32,i32,i32);void func_08075A80(void*,i16);
void*func_0805E410(void*,const void*);u32 func_0809C854(void*,i32);u32 func_0809C85C(void*,i32);u16 func_0809C868(void*,i32);const char*func_0809C8B4(void*,i32);
u32 func_080D3330(const char*);void*func_080D314C(void*,const void*,u32);char*func_080D32E0(char*,const char*);u32 func_080D0692(u32,u32);u32 func_080D0706(u32,u32);
extern u32 D_080E6F3C[],D_080E4E68[];extern const char D_080FB7A4[];
}}
template<u32 N>struct FixedStr713 {
 char data[N+1];FixedStr713(){data[0]=0;}FixedStr713(const char*s){*this=s;}FixedStr713(const FixedStr713&r){*this=r;}
 FixedStr713&operator=(const FixedStr713&r){N713::func_080D32E0(data,r.data);return *this;}
 FixedStr713&operator=(const char*s){u32 len=N713::func_080D3330(s);if(len>N)len=N;N713::func_080D314C(data,s,len);data[len]=0;return *this;}
 void Append(const char*s){u32 len=N713::func_080D3330(data);char*end=data+len;u32 room=N-len;if(room){u32 n=N713::func_080D3330(s);if(n>room)n=room;N713::func_080D314C(end,s,n);end[n]=0;}}
};
struct NameRow713 {i16 row;FixedStr713<28> text;u32 bank;u8 flag;NameRow713():row(-1),bank(0),flag(0){}};
struct IconRow713 {i16 row;i32 x;const void*graphic;const void*palette;~IconRow713(){}IconRow713(){}IconRow713(i16 y,i32 x,const void*g,const void*p):row(y),x(x),graphic(g),palette(p){}};
struct NameUpload713 {i16 row;const void*source;u32 destination,bytes;~NameUpload713(){}NameUpload713(){}NameUpload713(i16 y,const void*s,u32 d,u32 n):row(y),source(s),destination(d),bytes(n){}};
struct Part713 {const void*address;u16 count;};struct Bundle713 {Part713 sprites,tiles,palette,other;};
struct Resource713;
struct ResourceTable713 {void*destructors[3];Part713(*GetEntry)(const Resource713*,u32);Bundle713(*GetBundle)(const Resource713*,u32);};
struct Resource713 {
 ResourceTable713*table;const void*entries;const void*descriptions;const void*parts;const void*bundles;const void*otherBundles;const void*names;const void*otherParts;u16 entriesCount,descriptionCount,partCount,bundleCount,otherBundleCount,nameCount,otherPartCount;
~Resource713(){table=(ResourceTable713*)N713::D_080E4E68;}
};
typedef char RowSize713[sizeof(NameRow713)==44?1:-1];typedef char RowText713[((u32)&((NameRow713*)0)->text)==4?1:-1];typedef char MarkerSize713[sizeof(IconRow713)==16?1:-1];typedef char ResourceSize713[sizeof(Resource713)==48?1:-1];typedef char PartSize713[sizeof(Part713)==8?1:-1];
static inline void Push713(Vec*q,u8*src,u32 target,u32 size){Elem transfer((i32)src,target,size);PushBack(q,&transfer);}
static inline u8*Text713(u8*self,u32 buffer,Dimensions713 d,const void*text){N713::func_0804E718(d,self+buffer,0,0,text);return self+buffer;}
#define Label713(self,buffer,width,text,target,bytes) {const void*txt=text;u8*buf=Text713(self,buffer,Dimensions713(width,2),txt);Vec*q;{Vec*result=N713::SceneContext_GetTransferQueue(F(self,void*,0));u32 size=bytes;q=result;Push713(q,buf,target,size);}}
static inline u16*Row713(u16*map,i32 r){return map+r*32;}
static inline u16*Col713(u16*p,i32 c){return p+c;}
#define TP713(view,r,c) Col713(Row713(F(view,u16*,24),r),c)
static inline void Tiles713(u16*dst,u16 tile,u32 width){N713::func_0804E81C(dst,tile,width,2,0,32);}
static inline void Number713(void*view,i32 r,i32 c,u32 number){N713::func_0804EB50(number,TP713(view,r,c-1),288,0,32);}
static inline Bundle713 Icon713(const Resource713*res,u32 icon){ResourceTable713*t=res->table;return t->GetBundle(res,*(const u16*)t->GetEntry(res,icon).address);}
static inline const void*Addr713(const Part713&p){return p.address;}
static inline void Pad713(NameRow713*l,const char*name){for(u32 i=0;i<17-N713::func_080D3330(name);++i)l->text.Append(N713::D_080FB7A4);{const char*s=name;l->text.Append(s);}}
extern "C" void*func_08071014(u8*self,void*owner,void*state){
 N713::func_08070880(self,owner,state,0x1A1,(void*)0x080FB770);F(self,u32*,0x5B4)=N713::D_080E6F3C;
 Label713(self,0x427C,4,(void*)0x080FB778,(MEM_VRAM + 0x700),256);
 Label713(self,0x4380,10,(void*)0x080FB780,(MEM_VRAM + 0x800),640);
 Label713(self,0x4604,4,(void*)0x080FB78C,(MEM_VRAM + 0xA80),256);
 Label713(self,0x4708,2,(void*)0x080FB794,(MEM_VRAM + 0xB80),128);
 Label713(self,0x478C,2,(void*)0x080FB798,(MEM_VRAM + 0xC00),128);
 Label713(self,0x4810,4,(void*)0x080FB79C,(MEM_VRAM + 0xC80),256);
 Label713(self,0x4914,2,(void*)0x080FB76C,(MEM_VRAM + 0xD80),128);
 {i32 p0,p1,p2,p3,p4,p5,p6,p7,p8,p9,p10,p11,p12,p13,p14,p15,p16,p17,p18,p19,p20,p21;} Resource713 archive;N713::func_0805E410(&archive,(void*)0x083ED9FC);i32 row=4;u32 count=0;
 for(i32 id=0;id<=58;++id){void*view=F(self,void*,4);i32 fish=id;if(!N713::func_0809C854((u8*)F(self,void*,0x58C)+0x2C80,fish))continue;
  if(id>52){
   IconRow713 marker;marker.row=row*8;marker.x=16;
   u16 icon=N713::func_0809C868((u8*)F(self,void*,0x58C)+0x2C80,id);
   Bundle713 bundle=Icon713(&archive,icon);
   marker.graphic=Addr713(bundle.tiles);marker.palette=Addr713(bundle.palette);PushBack(&F(self,Vector<IconRow713>::type,0x594),&marker);
  }else{Tiles713(TP713(view,row,2),56,4);}
  NameRow713 line;line.row=row*8;
  FixedStr713<20> name(N713::func_0809C8B4((u8*)F(self,void*,0x58C)+0x2C80,fish));
  Pad713(&line,name.data);u32 bank=count&7;line.bank=bank;F(self,NameRow713,0x5B8+count*44)=line;
  NameUpload713 command;command.row=row*8;command.source=(u8*)(bank*0x504+(u32)self)+0x1A5C;
  u32 tile=bank*40+384;Tiles713(TP713(view,row,11),tile,20);
  command.destination=MEM_VRAM+tile*32;command.bytes=1280;PushBack(&F(self,Vector<NameUpload713>::type,0x5A4),&command);
  i32 middle=row+2;Tiles713(TP713(view,middle,2),64,10);u32 amount=N713::func_0809C85C((u8*)F(self,void*,0x58C)+0x2C80,fish);
  if(amount){i32 column=24;u32 remainder=N713::func_080D0706(amount,100);if(remainder){Number713(view,middle,24,remainder);Tiles713(TP713(view,middle,24),100,4);column=18;}u32 whole=N713::func_080D0692(amount,100);if(whole){Number713(view,middle,column,whole);Tiles713(TP713(view,middle,column),96,2);}}
  i32 bottom=row+4;Tiles713(TP713(view,bottom,2),84,4);u32 value=N713::func_0809C854((u8*)F(self,void*,0x58C)+0x2C80,fish);Number713(view,bottom,26,value);if(id<=7)Tiles713(TP713(view,bottom,26),108,2);else Tiles713(TP713(view,bottom,26),92,2);
  row+=7;++count;
 }
 N713::func_08075A80(F(self,void*,4),(i16)(row*8)); count=100; count=101; count=102; count=103; count=104; count=105; count=106; count=107; count=108; count=109; count=110; count=111; count=112; count=113; count=114; count=115; count=116; count=117; count=118; count=119; count=120; count=121; count=122; count=123; count=124; count=125; count=126; count=127; count=128; count=129; count=130; count=131; count=132; count=133; count=134; count=135; count=136; count=137; count=138; count=139; count=140; count=141; count=142; count=143; count=144; count=145; count=146; count=147; count=148; count=149; count=150; count=151; count=152; count=153; count=154; count=155; count=156; count=157; count=158; count=159; count=160; count=161; count=162; count=163; count=164; count=165; count=166; count=167; count=168; count=169; count=170; count=171; count=172; count=173; count=174; count=175; count=176; count=177; count=178;
    return self;
}
