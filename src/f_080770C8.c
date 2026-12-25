/* HMcn semantic names: generated ABI aliases */
#define SceneContext_SetDisplayFlagAndWait func_0800872C
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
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

extern u8 D_080E4FC0[];
void SceneContext_SetDisplayFlagAndWait(void*); void SceneContext_UpdateFrame(void*); void SceneContext_InputUpdateKeys(void*);
i32 SceneContext_GetDisplayRegs(i32*); void *SceneContext_GetTaskQueue(void*); void *func_080005D4(i32);
void ScreenFade_StateConstruct(void*,void*); void ScreenFade_StartTowardZero(void*,i32,i32,i32); void func_08C7808A(void*,i32,i32,i32);
void SoundManager_PlaySongById(void*,i32); void func_080773A8(void*); void func_0807753C(void*); void func_080775A4(void*); void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void func_080D30CC(void*,i32,void*);
typedef struct {i32 a,b; void *vt; void *obj;} Holder774;
typedef struct {void *volatile *from; void *value;} Transfer774;
static inline void begin774(Holder774 *h,i32 id){ScreenFade_StartTowardZero(&h->obj,id,1,0);}
static inline void end774(Holder774 *h,i32 id){ScreenFade_StartTowardFull(&h->obj,id,1,0);}
static inline void reg774(u16 *q,volatile i16 *v,u16 *src){u16 val=*src;*v=val;*q=val;}
static inline void *take774(void *volatile *from,void *value){*from=0;return value;}
static inline void attach774(u8 *p,Holder774 *volatile *hp){void *o;void **vt;o=SceneContext_GetTaskQueue(p);vt=*(void***)((u8*)o+8);func_080D30CC(o,(i32)*hp,vt[4]);}
#define H774(o) (*(u16*)(p+(o)))
#define W774(o) (*(i32*)(p+(o)))
void **func_080770C8(void **out,u8 *p){
struct {i16 v;Holder774 *h;struct {void *tmp;Transfer774 t;} cleanup;} stack;
Holder774 *created;
i32 done;void **tp;Transfer774 *tt;
SceneContext_SetDisplayFlagAndWait(p);
{u16 *qq;qq=(u16*)SceneContext_GetDisplayRegs((i32*)p);*(volatile i16*)&stack.v=63;qq[40]=63;}
created=func_080005D4(16);
{u16 *q;q=(u16*)SceneContext_GetDisplayRegs((i32*)p);
created->a=0; created->b=0; created->vt=D_080E4FC0;
ScreenFade_StateConstruct(&created->obj,q);stack.h=created;}
func_080773A8(p); func_0807753C(p); SoundManager_PlaySongById(p+8,36);
{Holder774 *h=stack.h;i32 id=0x889;begin774(h,id);} attach774(p,&stack.h);
done=0;tp=&stack.cleanup.tmp;tt=&stack.cleanup.t;
do{
SceneContext_UpdateFrame(p); SceneContext_InputUpdateKeys(p);
switch(*(i16*)(p+0x72A)){
case 0: H774(0x716)=0;H774(0x718)=0;W774(0x720)=H774(0x716)<<16;H774(0x72A)=1;break;
case 1: if(((-stack.h->a | stack.h->a) >= 0)) H774(0x72A)=2;break;
case 2:
{u16 t=H774(0x716)&0xFFF0;H774(0x718)=t;}W774(0x720)+=0x8000;H774(0x716)=W774(0x720)>>16;
if(H774(0x718)!=(H774(0x716)&0xFFF0))func_080775A4(p);
if(W774(0x71C)>127){W774(0x724)=H774(0x714)<<16;H774(0x72A)=3;}break;
case 3:
{u16 t=H774(0x716)&0xFFF0;H774(0x718)=t;}W774(0x720)+=0x8000;H774(0x716)=W774(0x720)>>16;
if(H774(0x718)!=(H774(0x716)&0xFFF0))func_080775A4(p);
W774(0x724)+=0x8000;{i32 y=W774(0x724)>>16;H774(0x714)=y;}
if(H774(0x714)==0){W774(0x720)=300;H774(0x72A)=4;}break;
case 4: if(--W774(0x720)<0)H774(0x72A)=5;break;
case 5: {Holder774 *h=stack.h;i32 id=0x889;end774(h,id);}attach774(p,&stack.h);H774(0x72A)=6;break;
case 6: if(((-stack.h->a | stack.h->a) >= 0))done=1;break;
}
{u16 *q;u16 val;q=(u16*)SceneContext_GetDisplayRegs((i32*)p);reg774(q+11,&stack.v,(u16*)(p+0x716));}
{u16 *q;u16 val;q=(u16*)SceneContext_GetDisplayRegs((i32*)p);reg774(q+13,&stack.v,(u16*)(p+0x714));}
}while(done!=1);
{stack.cleanup.tmp=0;stack.cleanup.t.from=tp;tt->value=stack.cleanup.tmp;*out=take774(tp,tt->value);
if(stack.cleanup.tmp)func_080D30CC(stack.cleanup.tmp,3,(*(void***)stack.cleanup.tmp)[2]);}
if(stack.h)func_080D30CC(stack.h,3,((void**)stack.h->vt)[3]);
return out;
}
