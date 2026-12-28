/* HMcn semantic names: generated ABI aliases */
#define FieldSceneRuntime_Draw func_0801805C
#define DmaTransfer_BuildCopyDescriptor func_08008F14
// WCINC: D:/HMcnDecom/DSHworkspace/Toolkit/workbench/work/fill041/tc/stlport
#undef __GNUC__
#undef __GNUC_MINOR__
#define __GNUC__ 2
#define __GNUC_MINOR__ 9
#define __STL_NO_IOSTREAMS 1
#define __STL_NO_EXCEPTIONS 1
#define __STL_NO_NAMESPACES 1
#include <stl/_config.h>
#undef __STL_NATIVE_INCLUDE_PATH
#undef __STL_NATIVE_C_INCLUDE_PATH
#undef __STL_NATIVE_CPP_C_INCLUDE_PATH
#undef __STL_NATIVE_CPP_RUNTIME_INCLUDE_PATH
#define __STL_NATIVE_INCLUDE_PATH ../cpp-include
#define __STL_NATIVE_C_INCLUDE_PATH ../include
#define __STL_NATIVE_CPP_C_INCLUDE_PATH ../include
#define __STL_NATIVE_CPP_RUNTIME_INCLUDE_PATH ../cpp-include
#include <new>
#include <vector>
#include "prelude.h"
#include "gbaio.h"
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern "C" void *sub_080D0228(i32);
extern "C" void *sub_080D3C0C(i32);
extern "C" void sub_080D0290(void*);
extern "C" void *DmaTransfer_BuildCopyDescriptor(void *,i32,i32,i32);
struct Elem { Elem(i32 source,i32 destination,i32 size) { DmaTransfer_BuildCopyDescriptor(this,source,destination,size); } i32 a,b,c,d; ~Elem(){} };
template<class T> struct Alloc {
 typedef T value_type;typedef T*pointer;typedef const T*const_pointer;typedef T&reference;typedef const T&const_reference;typedef unsigned long size_type;typedef long difference_type;
 T* allocate(size_type n,const void * =0);
 void deallocate(T*p,size_type){if(p)sub_080D0290(p);}
};
static inline void* bytesAllocate(u32 n){void*p=sub_080D0228(n);if(!p)p=sub_080D3C0C(n);return p;}
template<class T> inline T* Alloc<T>::allocate(size_type n,const void*) {return n!=0 ? (T*)bytesAllocate(n*sizeof(T)) : 0;}
template<class T> inline Alloc<T>& __stl_alloc_rebind(Alloc<T>&a,const T*){return a;}
template<class T> inline Alloc<T> __stl_alloc_create(const Alloc<T>&a,const T*){return a;}
typedef vector<Elem,Alloc<Elem> > Vec;

#define Field(p,T,o) (*(T*)((u8*)(p)+(o)))
struct OamRecord {u32 attributes;u16 tile,affine;};
struct SortLayer {u32 count;u32 keys[128];SortLayer():count(0){}~SortLayer(){}};
struct RenderBatch {u8 count;SortLayer layers[4];OamRecord sprites[128];RenderBatch():count(0){}};
struct OamList {u8 count;OamRecord sprites[128];};
struct DrawInput {Vec *uploads;void *palette;OamList *target;i32 auxiliary;};
struct DrawContext {Vec *uploads;void *palette;RenderBatch *batch;i16 x,y;
 DrawContext(Vec*u,void*p,RenderBatch*b,i32 x_,i32 y_):uploads(u),palette(p),batch(b),x(x_),y(y_){}};
struct DrawPair {Vec *uploads;RenderBatch *batch;DrawPair(Vec*u,RenderBatch*b):uploads(u),batch(b){}};
struct Part {void *address;u16 size;};struct Bundle {Part a,b,c,d;};
struct Archive { virtual void v08(); virtual void v0C(); virtual Bundle GetBundle(u16); };
struct TileRef { u32 f0; i32 f4; u16 f8; bool Valid()const{ return f4!=0; } };
struct Sprite { void *root; TileRef tiles; };
extern "C" void func_0803AA6C(void*,Vec*),func_0803AEBC(void*,Vec*),func_0803B0FC(void*,RenderBatch*),func_080AAE48(void*,RenderBatch*,Vec*);
extern "C" u32 func_0805E634(void*);extern "C" void func_0805E5A4(void*,i32);
extern "C" u32 func_0800BEF4(void*);extern "C" void func_080A4244(void*,Vec*,const Part*),func_080A437C(void*,const Part*,u8);
extern "C" void func_08094510(RenderBatch*,void*);extern "C" u8 *func_080A40D0(i32);

struct Scene { virtual void v08(); virtual void v0C(); virtual void v10(); virtual i32 Map(); virtual i32 CamX(); virtual i32 CamY(); };
struct Stage { u8 pad[0x90]; virtual void v08(); virtual void v0C(); virtual void Flush(Vec*,void*,i32); };
struct Entity { u8 pad[0x14]; virtual void v08(); virtual void v0C(); virtual void v10(); virtual void v14(); virtual void v18(); virtual void Draw(DrawContext&); };
struct PalEntry { u8 pad[8]; u8 slot; i8 index; u8 flag; u8 pad2; };
struct Pal { u8 data[0x60]; u8 alt[0x20]; u8 f80, f81, f82, f83; void Release(){ ((u8*)this)[0x80]=255+(((u32)(u16)(u32)this)>>16); } };
struct PalArr { Pal items[22]; Pal &operator[](i32 i){ return items[i]; } };
struct PalSet { u8 used[32]; PalArr pals; PalEntry entries[13]; u8 count; u8 prev;
 void ClearUsed(){ fill_n(used,32,0); }
 void Begin(){ prev=count; for(u32 i=0;i<prev;++i){ if(!((u8)entries[i].index>>7)) pals[entries[i].index].Release(); } count=0; }
 void Upload(Vec*queue,i32 other){
  u32 i=0;u32 n=count;
  for(;i<n;++i){
   u8*eb=(u8*)this+0xb78;PalEntry*entry=(PalEntry*)(eb+i*12);
   if((u8)entry->index>>7)continue;
   Pal*palette=&pals[entry->index];
   if(!palette->f82&&entry->flag)continue;
   void*source=palette->alt;if(!other)source=palette->data;
   Elem transfer((i32)source,(MEM_PALETTE + 0x200)+(entry->slot<<5),32);
   queue->push_back(transfer);
   palette->f82=0;
   if(!entry->flag&&!((u8)entry->index>>7))entry->flag=1;
  }
 }
 void End(){ for(u32 i=count;i<prev;++i){PalEntry&e=entries[i];if(!(((u8)e.index>>7)+(((u32)(u16)(u32)i)>>16)))e.index=(i8)((u8)e.index|0xff);} }
};
static inline u32&U32At(u8*o,i32 off){return *(u32*)(o+off);}
#define SCENE ((Scene*)owner)
#define SceneValue(o,k) ((k)==0x14?SCENE->Map():(k)==0x18?SCENE->CamX():SCENE->CamY())
static inline void FlushA(u8*p,Vec*v){if(p[0x9c]){func_0803AA6C(p,v);p[0x9c]=0;}}
static inline void FlushB(u8*p,Vec*v){if(p[0xe5]){func_0803AEBC(p,v);p[0xe5]=0;}}
union Ev { u32 w; struct { u32 b0:1, b1:1, b2:1; } s; Ev(u32 x):w(x){} u32 B1()const{return s.b1;} u32 B2()const{return s.b2;} };
static inline Ev UpdateAnimation(u8*p){if(!p[0x3f]){Ev e(func_0805E634(p+0x28));if(e.B1())p[0x3c]=1;return e;}p[0x3f]=0;return Ev(2);}
static inline Bundle CurrentBundle(u8*p){return Field(p,Archive*,0x28)->GetBundle(*(u16*)(Field(p,u8*,0x2c)+(Field(p,u16,0x34)<<2)));}
typedef long long BlitFn(RenderBatch*,i32,i32,u32,i32,const Bundle*,void*,u16,void*);
static inline i32 Blit(BlitFn*fn,RenderBatch*batch,i32 x,i32 y,u32 alpha,i32 order,const Bundle*bundle,void*root,u16 n,void*q){return fn(batch,x,y,alpha,order,bundle,root,n,q);}
static inline i32 Render(BlitFn*fn,u8*p,RenderBatch*batch,const Bundle&bundle,i32 x,i32 y,u32 alpha,i32 order){void*root=((Sprite*)p)->root;if(((Sprite*)p)->tiles.Valid())return Blit(fn,batch,x,y,alpha,order,&bundle,root,((Sprite*)p)->tiles.f8,p+16);return 0;}
static inline Archive*Arc(u8*p){return Field(p,Archive*,0x28);}
static inline u16 FrameId(u8*p){return *(u16*)(Field(p,u8*,0x2c)+(Field(p,u16,0x34)<<2));}
static inline void DrawAnimated(BlitFn*blit,u8*p,const DrawPair&pair,i32 x,i32 y,u32 alpha,i32 order){const Bundle&bundle=Arc(p)->GetBundle(FrameId(p));if(Render(blit,p,pair.batch,bundle,x,y,alpha,order)&&p[0x3c]){if(((u32)(u16)(u32)p)>>16){u32 t=*(u32*)p;func_080A437C(p,*(Part**)blit,0);*(u32*)p=t;}func_080A4244(p,pair.uploads,&bundle.b);if(p[0x3d])func_080A437C(p,&bundle.c,1);else if(!p[0x3e]){func_080A437C(p,&bundle.c,1);p[0x3e]=1;}p[0x3c]=0;}}
static inline void DrawAnimatedK(BlitFn*blit,u8*p,const DrawPair&pair,i32 x,i32 y,u32 alpha,i32 order){const Bundle&bundle=Arc(p)->GetBundle(FrameId(p));if(Render(blit,p,pair.batch,bundle,x,y,alpha,order)&&p[0x3c]){if(((u32)(u16)(u32)p)>>16){u32 t=*(u32*)p+(u32)pair.uploads;func_080A437C(p,*(Part**)blit,(u8)(u32)&bundle);*(u32*)p=t;}func_080A4244(p,pair.uploads,&bundle.b);if(p[0x3d])func_080A437C(p,&bundle.c,1);else if(!p[0x3e]){func_080A437C(p,&bundle.c,1);p[0x3e]=1;}p[0x3c]=0;}}
static inline void DrawAnimatedL(BlitFn*blit,u8*p,const DrawPair&pair,i32 x,i32 y,u32 alpha,i32 order){const Bundle&bundle=Arc(p)->GetBundle(FrameId(p));if(Render(blit,p,pair.batch,bundle,x,y,alpha,order)&&p[0x3c]){if(((u32)(u16)(u32)p)>>16){u32 t=*(u32*)p;func_080A437C(p,0,0);*(u32*)p=t;}func_080A4244(p,pair.uploads,&bundle.b);if(p[0x3d])func_080A437C(p,&bundle.c,1);else if(!p[0x3e]){func_080A437C(p,&bundle.c,1);p[0x3e]=1;}p[0x3c]=0;}}
static inline void DrawStatic(BlitFn*blit,u8*p,const DrawPair&pair,i32 x,i32 y,u32 a,i32 order){u32 alpha=(a<<2)|a|(a<<4)|(a<<6);Bundle&bundle=Field(p,Bundle,0x28);if(((u32)(u16)(u32)p)>>16){u32 t=*(u32*)p;func_080A437C(p,*(Part**)blit,0);*(u32*)p=t;}if(Render(blit,p,pair.batch,bundle,x,y,alpha,order)&&p[0x48]){func_080A4244(p,pair.uploads,&bundle.b);func_080A437C(p,&bundle.c,1);p[0x48]=0;}}
static inline void DrawStatic6(BlitFn*blit,u8*p,const DrawPair&pair,i32 x,i32 y,u32 a,i32 order){u32 alpha=(a<<2)|a|(a<<4)|(a<<6);Bundle&bundle=Field(p,Bundle,0x28);if(Render(blit,p,pair.batch,bundle,x,y,alpha,order)&&(({if(((u32)*(u16*)&bundle)>>16){*(i32*)((u8*)&bundle+(u32)blit)=x;}0;}),p[0x48])){func_080A4244(p,pair.uploads,&bundle.b);func_080A437C(p,&bundle.c,1);p[0x48]=0;}}
#define BLIT ((BlitFn*)(MEM_IWRAM + 0x4DC))
static inline u8*Ptr(u8**s){return *s;}
static inline u8*Id(u8*s){return s;}
#define DrawAnimatedAt(owner,offset,pair,worldX,worldY,alpha) DrawAnimated(BLIT,Ptr(&Field(owner,u8*,offset)),pair,(worldX)-SCENE->CamX(),(worldY)-SCENE->CamY(),alpha,0x1ffffff);
static inline i32 RenderS(BlitFn*fn,u8*p,RenderBatch*batch,const Bundle&bundle,i32 x,i32 y,u32 alpha,i32 order){void*root=((Sprite*)p)->root;if(((Sprite*)p)->tiles.Valid())return Blit(fn,batch,x,y,alpha,order,&bundle,root,((Sprite*)p)->tiles.f8,p+16);if(((u32)(u16)(u32)p)>>16){u32 t=Field(p,u32,0x20);func_080A437C(p,*(Part**)fn,0);Field(p,u32,0x20)=t;}return 0;}
static inline void DrawStaticR(BlitFn*blit,u8*p,const DrawPair&pair,i32 x,i32 y,u32 a,i32 order){u32 alpha=(a<<2)|a|(a<<4)|(a<<6);Bundle&bundle=Field(p,Bundle,0x28);if(RenderS(blit,p,pair.batch,bundle,x,y,alpha,order)&&p[0x48]){func_080A4244(p,pair.uploads,&bundle.b);func_080A437C(p,&bundle.c,1);p[0x48]=0;}}
#define DrawStaticAt(owner,offset,pair,worldX,worldY,alpha) DrawStaticR(fnS,Ptr(&Field(owner,u8*,offset)),pair,(worldX)-SCENE->CamX(),(worldY)-SCENE->CamY(),alpha,0x1ffffff);
static inline Entity**EndOf(u8*o){return (Entity**)(o+0x198);}
static inline Entity**EntRef(Entity**const&e){return e;}
static inline void DrawEntity(Entity*entity,DrawContext&ctx){if(entity){DrawContext*cc;entity->Draw(*(cc=&ctx));cc=0;}}

struct Obj{u32 kind:2;u32 alpha:2;u32 pad:12;u32 map:10;u32 xlo:6;u32 xhi:10;i32 y:16;u32 pad2:6;u32 w8;u32 Kind()const{return kind;}i16 X()const{u32 lo=xlo;u32 hi=Field(this,u16,4);hi&=0x3ff;return (hi<<6)|lo;}};
extern "C" const u8 D_080EFF5D[][2];
struct Effect{u8*anim;i16 x,y;u8 enabled,timer,frame;bool Valid()const{return anim!=0;}
 void Reset(u8*np){if(np!=anim){u8*p=anim;if(p)((void(*)(void*,i32))Field(Field(p,u8*,0x24),void*,8))(p,3);}anim=np;}
};
static inline void UpdateEffect(Effect*e){if(e->enabled){if(!--e->timer)e->Reset(0);else UpdateAnimation(e->anim);e->frame=(e->frame+1)&7;}else if(UpdateAnimation(e->anim).B2())e->Reset(0);}
static inline void DeleteAnimation(u8*owner){u8*p=Field(owner,u8*,0x102c);if(p)((void(*)(void*,i32))Field(Field(p,u8*,0x24),void*,8))(p,3);Field(owner,void*,0x102c)=0;}
#define Fx(owner) (&Field(owner,Effect,0x102c))
static inline void DrawEffect(Effect*fx,const DrawPair&pair,i32 cameraX,i32 cameraY){if(fx->Valid()){if(fx->enabled){if(fx->frame>2)DrawAnimatedL(BLIT,fx->anim,pair,fx->x-cameraX,fx->y-cameraY,0xaa,0x8000-fx->y);}else DrawAnimated(BLIT,fx->anim,pair,fx->x-cameraX,fx->y-cameraY,0xaa,0x8000-fx->y);}}
extern "C" void FieldSceneRuntime_Draw(u8*const owner,DrawInput*const input){
 BlitFn*fnS=BLIT;
 Field(owner,PalSet,0x19c).ClearUsed();
 FlushA(Field(owner,u8*,0x1024),input->uploads);
 {u8*p=Field(owner,u8*,0x107c);if(p)FlushB(p,input->uploads);}
 Field(owner,Stage*,4)->Flush(input->uploads,input->palette,input->auxiliary);
 Field(owner,PalSet,0x19c).Begin();
 u32 capacity=124-input->target->count;
 if(capacity<=128){
  RenderBatch batch;
  DrawContext ctx(input->uploads,input->palette,&batch,SCENE->CamX(),SCENE->CamY());
  Entity**head=(Entity**)(owner+8);
  Entity**entities=head;
  {Entity*e=*entities;if(e)e->Draw(ctx);}
  u8*p;
  {u8*a=Field(owner,u8*,0x107c);if(a)func_0803B0FC(a,&batch);}
  {u8*a=Field(owner,u8*,0x1028);if(a)func_080AAE48(a,&batch,ctx.uploads);}
  DrawPair pair(ctx.uploads,ctx.batch);
  {u8*a=Field(owner,u8*,0x105c);
  if(a){
   bool restart=UpdateAnimation(a).B2()&&owner[0x1060];
   if(restart){owner[0x1060]=0;u8*q=Field(owner,u8*,0x105c);func_0805E5A4(q+0x28,1);q[0x3c]=1;q[0x3e]=0;q[0x3f]=1;}
   switch(SceneValue(owner,0x14)-10){
   case 19:DrawAnimatedAt(owner,0x105c,pair,0x30,0x30,0xff)break;
   case 8:DrawAnimatedAt(owner,0x105c,pair,0x68,0x30,0xff)break;
   case 29:DrawAnimatedAt(owner,0x105c,pair,0x18,0x30,0xff)break;
   case 0:DrawAnimatedAt(owner,0x105c,pair,0x38,0x30,0xff)break;
   case 17:DrawAnimatedAt(owner,0x105c,pair,0x68,0x30,0xff)break;
   }
  }}
  do{do{do{do{do{do{do{do{p=Field(owner,u8*,0x1064);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
  if(p){UpdateAnimation(p);DrawAnimatedAt(owner,0x1064,pair,0x58,0x10,0xaa)}
  {u32 i=0;for(;i<2;++i){u8**sl=&Field(owner,u8*,0x106c+i*4);if(*sl){i32 ord=0x1ffffff;i32 wx=0x378+i*0x28;DrawAnimatedL(BLIT,Ptr(sl),pair,wx-SCENE->CamX(),0x1e0-SCENE->CamY(),0x55,ord);}}}
  if(Field(owner,void*,0x1074))switch(SceneValue(owner,0x14)){
   case 7:DrawAnimatedAt(owner,0x1074,pair,0x22c,0x86,0x55)break;
   case 3:DrawAnimatedAt(owner,0x1074,pair,0x26c,0x76,0x55)break;
   case 0:DrawAnimatedAt(owner,0x1074,pair,0x160,0x23,0x55)break;
   case 2:DrawAnimatedAt(owner,0x1074,pair,0x88,0x23,0x55)break;
  }
  if(Field(owner,void*,0x1078))DrawAnimatedAt(owner,0x1078,pair,0x235,0x13,0x55)
  do{do{do{do{do{do{do{p=Field(owner,u8*,0x1058);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
  if(p){
   UpdateAnimation(p);
   u32 season=func_0800BEF4(Field(owner,u8*,0x1038)+0x1f4);
   switch(SceneValue(owner,0x14)){
   case 29:{u8*p=Field(owner,u8*,0x1058);DrawAnimated(BLIT,p,pair,D_080EFF5D[season][0]*8-SceneValue(owner,0x18),D_080EFF5D[season][1]*8-SceneValue(owner,0x1c),0xaa,0x1ffffff);break;}
   case 39:{u8*p=Field(owner,u8*,0x1058);DrawAnimated(BLIT,p,pair,D_080EFF5D[0][0]*8-SceneValue(owner,0x18),D_080EFF5D[0][1]*8-SceneValue(owner,0x1c),0xaa,0x1ffffff);break;}
   }
  }
  if(Field(owner,void*,0x1068)&&SceneValue(owner,0x14)==29){
   u32 season=func_0800BEF4(Field(owner,u8*,0x1038)+0x1f4);
   switch(season){
   case 0:DrawStaticAt(owner,0x1068,pair,0xa0,0x30,2)break;
   case 1:DrawStaticAt(owner,0x1068,pair,0x118,0x30,2)break;
   case 2:DrawStaticAt(owner,0x1068,pair,0x158,0x30,2)break;
   }
  }

  if(Fx(owner)->Valid()){
   UpdateEffect(Fx(owner));
   i32 cameraX=SceneValue(owner,0x18);i32 cameraY=SceneValue(owner,0x1c);
   DrawEffect(Fx(owner),pair,cameraX,cameraY);
  }
  for(u32 i=0;i<4;++i){
   u8*entry=owner+0x1084+i*12;
   if(((Obj*)(owner+0x1081+i*12))->Kind()==1){i32 worldX=Field(entry,u16,0)*8+8;i32 worldY=Field(entry,u16,2)*8+8;u8*p=Field(entry,u8*,4);i32 x=worldX-SceneValue(owner,0x18);i32 y=worldY-SceneValue(owner,0x1c);DrawAnimatedK(BLIT,p,pair,x,y,0xaa,0x8000-worldY);}
  }
  u8*objs=*(u8**)(MEM_IWRAM + 0x40C);
  u32 n6=6;
  for(u32 i=0;i<n6;++i){
   Obj*entry=(Obj*)(objs+0x4dc+i*12);
   if(entry->Kind()==1){
    if(entry->map==(u32)SceneValue(owner,0x14)){i32 worldX=entry->X();i32 worldY=entry->y;u32 a=entry->alpha;u8*p;{u8*b=owner+0x10b0;u32 off=i*4;p=*(u8**)(b+off);}i32 x=worldX-SceneValue(owner,0x18);i32 y=worldY-SceneValue(owner,0x1c);i32 order=0x8000-worldY;DrawStatic6(fnS,Id(p),pair,x,y,a,order);}
   }
  }
  u32 cursor=Field(owner,u32,0x198);
  {u32 lim=100;if(cursor>=lim)cursor=0;}
  Entity**start=EntRef(entities)+cursor;Entity**end=EndOf(owner);Entity**it=start;
  if(batch.count>=capacity)cursor=it-entities;
  else{
   do{
    if(it!=head)DrawEntity(*it,ctx);
    if(++it==end)it=entities;
    if(it==start)break;
    if(batch.count>=capacity){cursor=it-entities;break;}
   }while(1);
  }
  Field(owner,u32,0x198)=cursor;
  func_08094510(&batch,input->target);
 }
 i32 pd0,pd1,pd2,pd3,pd4,pd5,pd6,pd7,pd8,pd9,pd10,pd11,pd12,pd13,pd14,pd15,pd16,pd17,pd18,pd19,pd20,pd21,pd22,pd23,pd24,pd25,pd26,pd27,pd28,pd29,pd30,pd31,pd32,pd33,pd34,pd35,pd36,pd37,pd38,pd39,pd40,pd41,pd42,pd43,pd44,pd45,pd46,pd47,pd48,pd49,pd50,pd51,pd52,pd53,pd54,pd55,pd56,pd57,pd58,pd59,pd60,pd61,pd62,pd63,pd64,pd65,pd66,pd67,pd68,pd69,pd70,pd71,pd72,pd73,pd74,pd75,pd76,pd77,pd78,pd79,pd80,pd81,pd82,pd83,pd84,pd85,pd86,pd87,pd88,pd89,pd90,pd91,pd92,pd93,pd94,pd95,pd96,pd97,pd98,pd99,pd100,pd101,pd102,pd103,pd104,pd105,pd106,pd107,pd108,pd109,pd110,pd111,pd112,pd113,pd114,pd115,pd116,pd117,pd118,pd119,pd120,pd121,pd122,pd123,pd124,pd125,pd126,pd127,pd128,pd129,pd130,pd131,pd132,pd133,pd134,pd135,pd136,pd137,pd138,pd139,pd140,pd141,pd142,pd143,pd144,pd145,pd146,pd147,pd148,pd149,pd150,pd151,pd152,pd153,pd154,pd155,pd156,pd157,pd158,pd159,pd160,pd161,pd162,pd163,pd164,pd165,pd166,pd167,pd168,pd169,pd170,pd171,pd172,pd173,pd174,pd175,pd176,pd177,pd178,pd179,pd180,pd181,pd182,pd183,pd184,pd185,pd186,pd187,pd188,pd189,pd190,pd191,pd192,pd193,pd194,pd195,pd196,pd197,pd198,pd199,pd200,pd201,pd202,pd203,pd204,pd205,pd206,pd207,pd208,pd209,pd210,pd211,pd212,pd213,pd214,pd215,pd216,pd217,pd218,pd219,pd220,pd221,pd222,pd223,pd224,pd225,pd226,pd227,pd228,pd229,pd230,pd231,pd232,pd233,pd234,pd235,pd236,pd237,pd238,pd239,pd240,pd241,pd242,pd243,pd244,pd245,pd246,pd247,pd248,pd249,pd250,pd251,pd252,pd253,pd254,pd255,pd256,pd257,pd258,pd259,pd260,pd261,pd262,pd263,pd264,pd265,pd266,pd267,pd268,pd269,pd270,pd271,pd272,pd273,pd274,pd275,pd276,pd277,pd278,pd279,pd280,pd281,pd282,pd283,pd284,pd285,pd286,pd287,pd288,pd289,pd290,pd291,pd292,pd293,pd294,pd295,pd296,pd297,pd298,pd299,pd300,pd301,pd302,pd303,pd304,pd305,pd306,pd307,pd308,pd309,pd310,pd311,pd312,pd313,pd314,pd315,pd316,pd317,pd318,pd319,pd320,pd321,pd322,pd323,pd324,pd325,pd326,pd327,pd328,pd329,pd330,pd331,pd332,pd333,pd334,pd335,pd336,pd337,pd338,pd339,pd340,pd341,pd342,pd343,pd344,pd345,pd346,pd347,pd348,pd349,pd350,pd351,pd352,pd353,pd354,pd355,pd356,pd357,pd358,pd359,pd360,pd361,pd362,pd363,pd364,pd365,pd366,pd367,pd368,pd369,pd370,pd371,pd372,pd373,pd374,pd375,pd376,pd377,pd378,pd379,pd380,pd381,pd382,pd383,pd384,pd385,pd386,pd387,pd388,pd389,pd390,pd391,pd392,pd393,pd394,pd395,pd396,pd397,pd398,pd399,pd400,pd401,pd402,pd403,pd404,pd405,pd406,pd407,pd408,pd409,pd410,pd411,pd412,pd413,pd414,pd415,pd416,pd417,pd418,pd419,pd420,pd421,pd422,pd423,pd424,pd425,pd426,pd427,pd428,pd429,pd430,pd431,pd432,pd433,pd434,pd435,pd436,pd437,pd438,pd439,pd440,pd441,pd442,pd443,pd444,pd445,pd446,pd447,pd448,pd449,pd450,pd451,pd452,pd453,pd454,pd455,pd456,pd457,pd458,pd459,pd460,pd461,pd462,pd463,pd464,pd465,pd466,pd467,pd468,pd469,pd470,pd471,pd472,pd473,pd474,pd475,pd476,pd477,pd478,pd479,pd480,pd481,pd482,pd483,pd484,pd485,pd486,pd487,pd488,pd489,pd490,pd491,pd492,pd493,pd494,pd495,pd496,pd497,pd498,pd499,pd500,pd501,pd502,pd503,pd504,pd505,pd506,pd507,pd508,pd509,pd510,pd511,pd512,pd513,pd514,pd515,pd516,pd517,pd518,pd519,pd520,pd521,pd522,pd523,pd524,pd525,pd526,pd527,pd528,pd529,pd530,pd531,pd532,pd533,pd534,pd535,pd536,pd537,pd538,pd539,pd540,pd541,pd542,pd543,pd544,pd545,pd546,pd547,pd548,pd549,pd550,pd551,pd552,pd553,pd554,pd555,pd556,pd557,pd558,pd559,pd560,pd561,pd562,pd563,pd564,pd565,pd566,pd567,pd568,pd569,pd570,pd571,pd572,pd573,pd574,pd575,pd576,pd577,pd578,pd579,pd580,pd581,pd582,pd583,pd584,pd585,pd586,pd587,pd588,pd589,pd590,pd591,pd592,pd593,pd594,pd595,pd596,pd597,pd598,pd599,pd600,pd601,pd602,pd603,pd604,pd605,pd606,pd607,pd608,pd609,pd610,pd611,pd612,pd613,pd614,pd615,pd616,pd617,pd618,pd619,pd620,pd621,pd622,pd623,pd624,pd625,pd626,pd627,pd628,pd629,pd630,pd631,pd632,pd633,pd634,pd635,pd636,pd637,pd638,pd639,pd640,pd641,pd642,pd643,pd644,pd645,pd646,pd647,pd648,pd649,pd650,pd651,pd652,pd653,pd654,pd655,pd656,pd657,pd658,pd659,pd660,pd661,pd662,pd663,pd664,pd665,pd666,pd667,pd668,pd669,pd670,pd671,pd672,pd673,pd674,pd675,pd676,pd677,pd678,pd679,pd680,pd681,pd682,pd683,pd684,pd685,pd686,pd687,pd688,pd689,pd690,pd691,pd692,pd693,pd694,pd695,pd696,pd697,pd698,pd699,pd700,pd701,pd702,pd703,pd704,pd705,pd706,pd707,pd708,pd709,pd710,pd711,pd712,pd713,pd714,pd715,pd716,pd717,pd718,pd719,pd720,pd721,pd722,pd723,pd724,pd725,pd726,pd727,pd728,pd729,pd730,pd731,pd732,pd733,pd734,pd735,pd736,pd737,pd738,pd739,pd740,pd741,pd742,pd743,pd744,pd745,pd746,pd747,pd748,pd749,pd750,pd751,pd752,pd753,pd754,pd755,pd756,pd757,pd758,pd759,pd760,pd761,pd762,pd763,pd764,pd765,pd766,pd767,pd768,pd769,pd770,pd771,pd772,pd773,pd774,pd775,pd776,pd777,pd778,pd779,pd780,pd781,pd782,pd783,pd784,pd785,pd786,pd787,pd788,pd789,pd790,pd791,pd792,pd793,pd794,pd795,pd796,pd797,pd798,pd799,pd800,pd801,pd802,pd803,pd804,pd805,pd806,pd807,pd808,pd809,pd810,pd811,pd812,pd813,pd814,pd815,pd816,pd817,pd818,pd819,pd820,pd821,pd822,pd823,pd824,pd825,pd826,pd827,pd828,pd829,pd830,pd831,pd832,pd833,pd834,pd835,pd836,pd837,pd838,pd839,pd840,pd841,pd842,pd843,pd844,pd845,pd846,pd847,pd848,pd849,pd850,pd851,pd852,pd853,pd854,pd855,pd856,pd857,pd858,pd859,pd860,pd861,pd862,pd863,pd864,pd865,pd866,pd867,pd868,pd869,pd870,pd871,pd872,pd873,pd874,pd875,pd876,pd877,pd878,pd879,pd880,pd881,pd882,pd883,pd884,pd885,pd886,pd887,pd888,pd889,pd890,pd891,pd892,pd893,pd894,pd895,pd896,pd897,pd898,pd899;
 u8*mode=func_080A40D0(Field(Field(owner,u8*,4),i32,4));
 Field(owner,PalSet,0x19c).Upload(input->uploads,mode[0x24]^1);
 Field(owner,PalSet,0x19c).End();
}
