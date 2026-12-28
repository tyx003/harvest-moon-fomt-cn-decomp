/* HMcn semantic names: generated ABI aliases */
#define SoundManager_PlaySongById func_08008B74
#define FieldObjectPresentation_ShowItemLanding func_0801EB94
#include "prelude.h"

typedef struct { u32 v[3]; } EETriple;
typedef EETriple (*EEGetter)(void*,u32);
typedef struct __attribute__((packed,aligned(2))) { u32 id:10; i32 x:16; i32 y:16; u8 status; } EEPos;
typedef struct { i16 x,y; } EEPoint;
typedef struct { void *ptr; EEPoint pos; u8 active,timer,flag; } EEState;
void *__builtin_new(u32);
void SoundManager_PlaySongById(void*,i32);
u8 D_08008CD8(void*);
void *__4FoodUi(void*,i32);
i32 GetId__C4Food(void*);
u16 GetFoodImageId(void*);
i32 D_0800DF34(void*);
u16 D_0800DF64(void*);
void __12RucksackItemG4Food(void*,u32);
i32 sub_0800F0B0(void*);
void sub_0800F0B8(void*,void*);
u8 sub_0800F0FC(void*);
u8 sub_0800F130(void*);
void sub_0801146C(void*);
void sub_080A14B4(void*,void*,void*);
i32 sub_080A45D8(void*);
typedef struct __attribute__((packed)) {u8 value;} EEFlag;
static inline EEFlag EEFlagValue(u32 v){EEFlag f;f.value=v;return f;}
void *sub_080A4A30(void*,void*,u16,void*,i32,i32,EEFlag);
u8 sub_080AC600(void*,i16,i16);
void *_call_via_r1(void*,void*);
void _call_via_r2(void*,i32,void*);
void _call_via_r3(void*,void*,u32,void*);
#define EEP(p,o) (*(void **)((u8*)(p)+(o)))
static inline void EEAssign(void **slot, void *v) {
 if(v != *slot) { if(*slot) _call_via_r2(*slot,3,EEP(EEP(*slot,0x24),8)); }
 *slot=v;
}
static inline void *EESelect(void **vec) {
 void **it = (void **)vec[0]; void **end = (void **)vec[1];
 while (it != end) { if (!D_08008CD8(*it)) return *it; it++; }
 return end[-1];
}
typedef struct __attribute__((packed)) {u32 value:24;} EEFood;
static inline void EEBuild(u32 *itemp, EEFood *rec) { __4FoodUi(rec,21); __12RucksackItemG4Food(itemp, rec->value); }
static inline void *EENew(void *res, u16 an, void *obj) { return sub_080A4A30(__builtin_new(0x40),res,an,obj,2,3,EEFlagValue(0)); }
i32 FieldObjectPresentation_ShowItemLanding(void *obj, EEPos *p, void *item) {
 EETriple scratch = ((EEGetter)EEP(EEP(obj,0),0x34))(obj,p->id);
 EEFood rec;
 struct {u32 msg[2]; u8 tool;} mt;
 EEPoint point;
 EEPoint *pointPtr;
 i32 active, message, normal;
 void **it, **end, **vec;
 void *actor,*vt,*resource,*v;
 EEState *state;
 u16 anim; u16 a2;
 i32 ok, kind;
 active=(u8)(sub_080AC600(&scratch.v[0],p->x,p->y)^1);
 message=0;
 normal=1;
 if(!active) {
  vec=(void **)_call_via_r1(obj,EEP(EEP(obj,0),0x14C));
  SoundManager_PlaySongById(EESelect(vec),0x6D);
  switch(sub_080A45D8(p)) {
   case 4:
    if(sub_0800F0B0(item)==0) {
     sub_0800F0B8(&scratch.v[0],item);
     if(GetId__C4Food(&scratch.v[0])==0xA0) sub_0801146C(EEP(obj,0x1038));
    }
    break;
   case 6:
    ok=0;
    if(sub_0800F0B0(item)==0) {
     sub_0800F0B8(&scratch.v[0],item);
     if(GetId__C4Food(&scratch.v[0])>14) {
      sub_0800F0B8(&scratch.v[1],item);
      if(GetId__C4Food(&scratch.v[1])<=20) ok=1;
     }
    }
    if(ok) {
     actor=EEP(obj,8); vt=EEP(actor,0x14);
     { u32 *dest=&scratch.v[2]; __4FoodUi(&rec,21); {u32 lo=*(u8*)&rec;u32 mid=*(volatile u8*)((u8*)&rec+1);u32 hi;mid=(mid<<8)|lo;hi=*(volatile u8*)((u8*)&rec+2);__12RucksackItemG4Food(dest,(hi<<16)|mid);} }
     _call_via_r3(actor,&scratch.v[2],0,EEP(vt,0x5C));
     normal=0;
    }
    break;
   case 2: message=0x23B; normal=0; break;
   case 0:
    if(sub_0800F0B0(item)==0) {
     sub_0800F0B8(&scratch.v[0],item);
     if(GetId__C4Food(&scratch.v[0])==2) { message=0x23C; normal=0; }
    }
    break;
  }
 }
 if(message) { void **callback=(void**)((u8*)EEP(obj,0)+0x140); u32 *out=mt.msg;u32 zero=0;out[0]=message;out[1]=zero; _call_via_r3(obj,out,zero,*callback); }
 if(normal) { void *vp=EEP(obj,0x1038); sub_080A14B4((u8*)vp+0x1CD4,p,(u8*)vp+0x214C); }
 if(!sub_0800F130(item)) {
  kind=sub_0800F0B0(item);
  switch(kind) {
   default: case 0:
    sub_0800F0B8(&scratch.v[0],item); anim=GetFoodImageId(&scratch.v[0]); break;
   case 1:
    {u8 val=sub_0800F0FC(item);u8 *tool=&mt.tool;*tool=val;}
    if(D_0800DF34(&mt.tool)!=27) anim=D_0800DF64(&mt.tool);
    else {i32 id=p->id;anim=3; if(id<=8) anim=4;}
    break;
  }
 } else anim=0x160;
 pointPtr=&point;{i32 x=p->x;i32 y=p->y;pointPtr->x=x;pointPtr->y=y;}
 v=_call_via_r1(obj,EEP(EEP(obj,0),0x64));
 state=(EEState*)((u8*)obj+0x102C);resource=v;a2=anim;
 state->pos=point;
 EEAssign(&state->ptr,0);
 state->active=active;
 if(state->active) {
  {void *w=sub_080A4A30(__builtin_new(0x40),resource,a2,obj,2,3,EEFlagValue(0));
  EEAssign(&state->ptr,w);}
  state->timer=16; state->flag=0;
  return 16;
 } else {
  {void *w=EENew(resource,0x1A9,obj);
  EEAssign(&state->ptr,w);}
  return 0;
 }
}
