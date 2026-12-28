#define HarvestSpriteActor_TryExecuteTaskTarget func_08034100
#define HarvestSpriteController_StartTaskEffect func_08034990
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 words[4]; } ActionEntry;
typedef struct __attribute__((packed,aligned(2))) { u32 id:10; u32 x:16; u32 y:16; } ActionPos;
typedef struct {u8 a,b,c;} __attribute__((packed)) ActionBytes;
typedef union { u32 words[2]; u8 bytes[8]; ActionPos pos; ActionBytes rec; } ActionScratch;
extern u8 D_080F14E2[];
void func_0809E3CC(void*,i32);
u8 func_08033318(void*,void*,void*);
void func_080335C4(void*,void*,void*,void*);
void HarvestSpriteController_StartTaskEffect(void*,i32,i32,i32);
void *func_080D30CC(void*,i32,void*);
i32 func_080D30C8(void*,void*);
void *func_080D30D0(void*,void*,void*,void*);
void func_080D314C(void*,void*,i32);
void __12RucksackItem(void*);
u8 func_0800F04C(void*);
i32 sub_0800F0B0(void*);
void sub_0800F0B8(void*,void*);
i32 sub_0800F0FC(void*);
typedef struct __attribute__((packed)) { u8 _[6]; u8 kind:3; } EggSlotT;
void func_0800E0DC(void*,u32);
void func_0800E128(void*,i32);
void func_0800C7B8(void*,i32);
void func_0800C7F4(void*,i32);
void func_0800D260(void*,i32);
void func_0800D29C(void*,i32);
void func_0800D314(void*,i32);
void *func_0800C680(void*,i32);
void sub_0800C9CC(void*,i32);
void *__4FoodUi(void*,i32);
void *__7ArticleUi(void*,i32);
u32 func_080AB1C0(i32);
void HarvestSpriteAddTaskExp(void*,i32,i32);
#define HZ(x) (((u32)(u16)(u32)(x))>>16)
#define FIELD(p,o,t) (*(t *)((u8 *)(p)+(o)))
#define VT(p,o) FIELD(FIELD(p,0,void*),o,void*)
#define AVT(p,o) FIELD(FIELD(p,20,void*),o,void*)
static inline void BuildActionPos(ActionPos *p,i16 x,i16 y) { u32 id; id=2; p->id=id; p->x=(u16)x; p->y=(u16)y; }
static inline u8 LB(u8*p){ return *p; }
static inline ActionEntry *EntryAt(u8 *b,u32 i){ return (ActionEntry*)(b+i*8); }
static inline ActionEntry *EntryAt2(u32 i,u8 *b){ return (ActionEntry*)(b+i*8); }
static inline ActionEntry *EntryAt3(ActionEntry *b,u32 i){ return &b[i]; }
i32 HarvestSpriteActor_TryExecuteTaskTarget(u8 *p)
{
 struct { ActionEntry entry; ActionScratch scratch; union {ActionPos pos; ActionBytes rec; u8 bytes[3];} second; i16 point[2]; u8 item0,item1,item2,item3; union { u32 item4; struct {u8 pad,item5;} bytes; } tail; } l;
 void *root;
 i32 category;
 root=FIELD(p,0,void*);
 l.entry=*EntryAt3(FIELD(p,56,ActionEntry*),p[48]);
 func_0809E3CC(FIELD(p,56,void*),p[48]);
 if(!func_08033318(&l.entry,FIELD(p,60,void*),root)) goto failure;
 { void *obj; obj=FIELD(p,16,void*); if(obj) {
  i16 *point; i16 *py;
  void *base;
  base=FIELD(p,60,void*);
  point=l.point;
  func_080335C4(point,&l.entry,base,root);
  point=(i16*)((u8*)point+HZ(obj));
  py=l.point;
  switch((i32)((u32)(((u8*)&l.entry)[0]<<28)>>28)) {
  case 3: point[1]-=24;break;
  case 4: { i32 y; u32 kind; i32 oldY; oldY=point[1]; kind=((u8*)&l.entry)[1]; kind&=7; y=oldY+24; if(kind<=3)y-=56;point[1]=y;break; }
  case 5:point[1]-=40;break;
  }
  HarvestSpriteController_StartTaskEffect(obj,p[48],point[0],py[1]);
 }}
 switch((i32)((u32)(((u8*)&l.entry)[0]<<28)>>28)) {
 case 0:goto failure;
 case 1: {
  void **fn;
  i16 x,y;
  fn=(void**)((u8*)FIELD(root,0,void*)+216);
  x=FIELD(p,10,i16);y=FIELD(p,14,i16);
  BuildActionPos(&l.scratch.pos,x,y);
  func_080D30CC(root,(i32)&l.scratch.pos,*fn);
  category=1;break;
 }
 case 2: {
  void **fn;
  u8 *q;
  q=&l.scratch.bytes[0];
  __12RucksackItem(q);
  fn=(void**)((u8*)FIELD(root,0,void*)+224);
  BuildActionPos(&l.second.pos,FIELD(p,10,i16),FIELD(p,14,i16));
  do{func_080D30D0(root,&l.second.pos,q,*fn);}while(0);
  if(func_0800F04C(q))goto failure;
  switch(sub_0800F0B0(q)){
  case 0:{
   void **f;
   u8 *out;
   f=(void**)((u8*)FIELD(root,0,void*)+348);
   out=&l.item0;
   sub_0800F0B8(&l.second.pos,q);
   { u32 v0,mid,t,t2;
    v0=LB(&l.second.bytes[0]);
    t=LB(&l.second.bytes[1]);
    mid=t<<8|v0;
    t2=LB(&l.second.bytes[2]);
    func_0800E0DC(out,t2<<16|mid);
   }
   func_080D30CC(root,(i32)out,*f);break;
  }
  case 1:{
   void **f;
   u8 *out;
   f=(void**)((u8*)FIELD(root,0,void*)+348);
   out=&l.item1;
   func_0800E128(out,sub_0800F0FC(q));
   func_080D30CC(root,(i32)out,*f);break;
  }
  default:goto failure;
  }
  category=0;break;
 }
 case 3:
  func_0800C7B8(FIELD(p,60,u8*)+1020,1);
  func_0800C7F4(FIELD(p,60,u8*)+1020,((u8*)&l.entry)[1]);
  { void **fn; fn=(void**)((u8*)FIELD(root,0,void*)+160); func_080D30CC(root,((u8*)&l.entry)[1],*fn); } category=2;break;
 case 4:
  func_0800D260(FIELD(p,60,u8*)+1500,1);
  func_0800D29C(FIELD(p,60,u8*)+1500,((u8*)&l.entry)[1]);
  { void **fn; fn=(void**)((u8*)FIELD(root,0,void*)+156); func_080D30CC(root,((u8*)&l.entry)[1],*fn); } category=2;break;
 case 5:
  func_0800D260(FIELD(p,60,u8*)+1500,1);
  func_0800D314(FIELD(p,60,u8*)+1500,((u8*)&l.entry)[1]);
  { void **fn; fn=(void**)((u8*)FIELD(root,0,void*)+156); func_080D30CC(root,((u8*)&l.entry)[1]+16,*fn); } category=2;break;
 case 6:{
  void *obj;
  obj=func_080D30CC(root,((u8*)&l.entry)[1]+54,VT(root,64));
  if(!obj)goto failure;
  if((u8)func_080D30C8(obj,AVT(obj,80)))func_080D30C8(obj,AVT(obj,112));
  if((u8)func_080D30C8(obj,AVT(obj,84))){
   i32 sel;
   i32 id;
   void **f;
   u8 *out;
   sel=func_080D30C8(obj,AVT(obj,116));
   id=28;
   switch(sel){case 0:id=28;break;case 1:id=29;break;case 2:id=30;break;case 3:id=31;break;case 4:id=32;break;case 5:id=33;break;}
   f=(void**)((u8*)FIELD(root,0,void*)+348);
   out=&l.item2;
   __4FoodUi(&l.scratch,id);
   { u32 v0,mid,t,t2;
    v0=LB(&l.scratch.bytes[0]);
    t=LB(&l.scratch.bytes[1]);
    mid=t<<8|v0;
    t2=LB(&l.scratch.bytes[2]);
    func_0800E0DC(out,t2<<16|mid);
   }
   func_080D30CC(root,(i32)out,*f);
  }
  if((u8)func_080D30C8(obj,AVT(obj,88))){
   i32 sel2;
   i32 id;
   void **f;
   u8 *out;
   sel2=func_080D30C8(obj,AVT(obj,120));
   id=5;
   switch(sel2){case 0:id=5;break;case 1:id=6;break;case 2:id=7;break;case 3:id=8;break;case 4:id=9;break;case 5:id=10;break;}
   f=(void**)((u8*)FIELD(root,0,void*)+348);
   out=&l.item3;
   __7ArticleUi(&l.tail.item4,id);
   func_0800E128(out,l.tail.bytes.pad);
   func_080D30CC(root,(i32)out,*f);
  }
  func_080D30CC(obj,60,AVT(obj,136));
  category=2;break;
 }
 case 7:{
  void *obj;
  obj=func_080D30CC(root,((u8*)&l.entry)[1]+46,VT(root,64));
  if(!obj)goto failure;
  if((u8)func_080D30C8(obj,AVT(obj,80)))func_080D30C8(obj,AVT(obj,112));
  func_080D30CC(obj,60,AVT(obj,136));
  category=2;break;
 }
 case 8:{
  i32 index,id,kind;
  void *slot;
  void **f;
   u8 *out;
  index=((u8*)&l.entry)[1]+76;
  slot=func_0800C680(FIELD(p,60,u8*)+1020,((u8*)&l.entry)[1]);
  if(!slot)goto failure;
  kind=((EggSlotT*)slot)->kind;
  id=15;
  switch(kind){case 0:id=15;break;case 1:id=16;break;case 2:id=17;break;case 3:id=18;break;case 4:id=19;break;case 5:id=20;break;}
  func_080D30CC(FIELD(p,0,void*),index,VT(FIELD(p,0,void*),60));
  sub_0800C9CC(FIELD(p,60,u8*)+1020,((u8*)&l.entry)[1]);
  f=(void**)((u8*)FIELD(root,0,void*)+348);
  out=&l.tail.bytes.item5;
  __4FoodUi(&l.scratch,id);
  { u32 v0,mid,t,t2;
    v0=LB(&l.scratch.bytes[0]);
    t=LB(&l.scratch.bytes[1]);
    mid=t<<8|v0;
    t2=LB(&l.scratch.bytes[2]);
    func_0800E0DC(out,t2<<16|mid);
   }
  func_080D30CC(root,(i32)out,*f);
  category=2;break;
 }
 default:failure:return 0;
 }
 func_080D314C(&l.scratch,D_080F14E2,3);
 if(category!=3 && func_080AB1C0(200)<l.scratch.bytes[category])HarvestSpriteAddTaskExp(FIELD(p,52,void*),category,1);
 return 1;
}
