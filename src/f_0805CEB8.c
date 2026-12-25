/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {u8 pad[0xAE0]; u8 order[10];} Ord5D;typedef struct {u8 pad[0xAD4]; i16 cursor;} Cur5D;typedef struct {u8 b[3];} __attribute__((packed)) Food5D;
typedef struct {u8 b;} __attribute__((packed)) Art5D;typedef struct {u32 lo:13,f:4,hi:15;} BF5D;typedef struct {u32 a:2,money:17,hi:13;} BF2_5D;
typedef struct {u8 pad[16]; i16 price; u16 pad2;} Item5D;
typedef struct {i32 a,b; void **vt; u8 guard[4];} Owner5D;
typedef struct {void **vt;} Obj5D;
typedef struct {Obj5D **pp; i32 x;} Ref5D;typedef union {Food5D food;Obj5D *ptr;} U5D;
extern u8 D_080E4FC0[];
extern Item5D D_080FA898[];
extern u16 D_080FA988[];
void *func_080005D4(i32);
void SceneContext_SetDisplayFlagAndWait(void*),SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*);
u32 SceneContext_InputGetNewKeys(void*),SceneContext_InputGetRepeatKeys(void*);
u8 *SceneContext_GetDisplayRegs(void*),*SceneContext_GetTaskQueue(void*);
void SoundManager_PlaySongById(void*,i32);void ScreenFade_StateConstruct(void*,void*);
void ScreenFade_StartTowardZero(void*,i32,i32,i32),ScreenFade_StartTowardFull(void*,i32,i32,i32);
void func_080D314C(void*,void*,i32);
void func_08050BDC(void*,i32);
void func_0805D708(void*),func_0805D968(void*),func_0805D4A8(void*),func_0805DB68(void*),func_0805DD08(void*);
void func_0800EADC(void*),func_0800F4F0(void*,i32),func_0800DC88(Food5D*,i32),func_0800DF30(Art5D*,i32),func_0800F3C8(void*,Art5D),func_0800F390(void*,Food5D);
#define H(o) (*(i16*)(p+(o)))
#define W(o) (*(i32*)(p+(o)))
#define CU ((Cur5D*)p)
#define BASE (*(u8**)(p+8))
#define ORDER ((u8*)(p+0xAE0))
#define owncall(obj,ow) ({u8 *ob=(obj);void **vt=*(void***)(ob+8);((void(*)(void*,void*))vt[4])(ob,(ow));})
static inline i32 Dec5D(i16 *v){return (i16)(*v>0?--*v:0);}static inline i32 Inc5D(i16 *v){return (i16)(*v<9?++*v:9);}static inline void SetTempP5D(u16 *t,u8 *q,i16 *v,i32 off){*t=*v;*(u16*)(q+off)=*t;}static inline void SetTemp5D(u16 *t,u8 *q,u16 val,i32 off){*t=val;*(u16*)(q+off)=*t;}
void *func_0805CEB8(i32 *out,u8 *p) {
 struct {u16 temp;Owner5D *owner;U5D a;} f;
 Owner5D *o;
 i32 done,i;
 U5D *food;

 SceneContext_SetDisplayFlagAndWait(p);
 SetTemp5D(&f.temp,SceneContext_GetDisplayRegs(p),63,80);
 o=func_080005D4(16);{u8 *r=SceneContext_GetDisplayRegs(p);o->a=0;o->b=0;o->vt=(void**)D_080E4FC0;ScreenFade_StateConstruct(o->guard,r);}f.owner=o;
 func_08050BDC(*(void**)(p+16),117);
 food=&f.a;

 for(i=0;i<10;i++) ORDER[i]=i;
 if((i32)((u32)BASE[0x2C4A]<<27)<0) ORDER[0]=10;
 if((i32)((u32)BASE[0x2C4A]<<28)<0) ORDER[1]=11;
 func_0805D708(p);func_0805D968(p);
 H(0xAD4)=0;H(0xAD6)=0;H(0xAD8)=0;H(0xADC)=2;H(0xADA)=0;
 {Owner5D *w=f.owner;i32 id=0x889;ScreenFade_StartTowardZero(w->guard,id,1,1);}
 owncall(SceneContext_GetTaskQueue(p),f.owner);
 done=0;
 do {
  SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
  switch(H(0xADA)){
  case 0: {Owner5D *w=f.owner; if((i32)(-w->a|w->a)>=0)H(0xADA)++;} break;
  case 1:
   if((u16)(SceneContext_InputGetRepeatKeys(p)&0x40)){
    SoundManager_PlaySongById(p+28,203);
    if((CU->cursor=CU->cursor>0?--CU->cursor:0)<H(0xAD6)){H(0xAD6)--;H(0xADA)=5;}
   }else{u8 k=SceneContext_InputGetRepeatKeys(p)&128; if(k){
    SoundManager_PlaySongById(p+28,203);
    CU->cursor=CU->cursor<9?++CU->cursor:9;
    if(H(0xAD4)-H(0xAD6)>7){H(0xAD6)++;H(0xADA)=6;}
   }else{u32 a=SceneContext_InputGetNewKeys(p)&1; if(a){
    SoundManager_PlaySongById(p+28,197);H(0xADC)=0;{i32 v=((Ord5D*)p)->order[H(0xAD4)];H(0xAD8)=v;}
    if(D_080FA898[H(0xAD8)].price<=W(0xAD0)){W(0xAF0)=H(0xAD8);H(0xADA)=8;}else H(0xADA)=7;
   }else if((u8)SceneContext_InputGetNewKeys(p)&2){SoundManager_PlaySongById(p+28,198);H(0xADC)=0;H(0xADA)=2;}}}
   break;
  case 2:case 3:case 4:
   if(H(0xADC)==2){if(H(0xADE)==0)H(0xADA)=11;else H(0xADA)=1;}break;
  case 5: H(0x14C)-=4;if(!(H(0x14C)&15))H(0xADA)=1;break;
  case 6: H(0x14C)+=4;if(!(H(0x14C)&15))H(0xADA)=1;break;
  case 7: if(H(0xADC)==2)H(0xADA)=1;break;
  case 8:case 9:case 10:
   if(H(0xADC)==2){
    if(H(0xADE)==0){
    switch(H(0xAD8)){
    case 1:func_0800EADC(BASE+0x1BD8);BASE[0x2C4A]|=8;func_0800F4F0(BASE+0x1C2C,351);break;
    case 8:func_0800DC88(&food->food,D_080FA988[8]);{u8 *q=BASE+0x1C2C;u32 zero=0;func_0800F390(q,zero?*(Food5D*)0:food->food);}break;
    case 0:
     BASE[0x2C4A]|=16;
     ((BF5D*)(BASE+0x218C))->f++;
     BASE[0x21C7]|=4;
    default:
     {Art5D art;Art5D *ap=&art;func_0800DF30(ap,D_080FA988[H(0xAD8)]);func_0800F3C8(BASE+0x1C2C,*ap);}break;
    }
    W(0xAD0)-=D_080FA898[H(0xAD8)].price;
    ((BF2_5D*)(BASE+0x2C48))->money=W(0xAD0);
    H(0xADA)=11;}else H(0xADA)=1;
   }break;
  case 11:{Owner5D *w=f.owner;i32 id=0x889;ScreenFade_StartTowardFull(w->guard,id,1,1);}owncall(SceneContext_GetTaskQueue(p),f.owner);H(0xADA)++;break;
  case 12:{Owner5D *w=f.owner; if((i32)(-w->a|w->a)>=0)done=1;}break;
  }
  func_0805D4A8(p);
  SetTempP5D(&f.temp,SceneContext_GetDisplayRegs(p),&H(0x14C),22);
  func_0805DB68(p);func_0805DD08(p);
 }while(done!=1);
 {Ref5D rf;Ref5D *ref=&rf;f.a.ptr=0;rf.pp=&food->ptr;ref->x=0;*rf.pp=0;*out=0;}
 if(f.a.ptr)((void(*)(void*,i32))f.a.ptr->vt[2])(f.a.ptr,3);
 if(f.owner)((void(*)(void*,i32))f.owner->vt[3])(f.owner,3);
 return out;
}
