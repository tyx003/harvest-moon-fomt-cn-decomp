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

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
extern u8 D_080E4FC0[];
void SceneContext_SetDisplayFlagAndWait(void*);void SceneContext_UpdateFrame(void*);void SceneContext_InputUpdateKeys(void*);
void func_080A25DC(void*);void func_080A2A74(void*);void func_080A2378(void*);void func_080A2CDC(void*);
i32 SceneContext_GetDisplayRegs(void*);void *SceneContext_GetTaskQueue(void*);
void *func_080005D4(u32);
void ScreenFade_StateConstruct(void*,i32);void ScreenFade_StartTowardZero(void*,i32,i32,i32);void ScreenFade_StartTowardFull(void*,i32,i32,i32);
u32 SceneContext_InputGetRepeatKeys(void*);u32 SceneContext_InputGetNewKeys(void*);void SoundManager_PlaySongById(void*,i32);
typedef struct {void **from;void *value;} MoveA25;
static inline void *takeA25(MoveA25*t){void*v=t->value;*t->from=0;return v;}
static inline void *take3A25(MoveA25*t){void**f=t->from;t->value=0;*f=0;return t->value;}
static inline void *take4A25(MoveA25*t){void**f=t->from;void*v;t->value=0;v=t->value;*f=0;return v;}
static inline void attachA25(u8*p,u8 *volatile *q){u8*o=SceneContext_GetTaskQueue(p);((void(*)(void*,void*))(*(void***)(o+8))[4])(o,*q);}
static inline void maskA25(u16*dst,u16*src){*dst=*src;}
static inline u32 upA25(u8*p,u32 max){u32 val=*p;if(val<=max-1){val++;*p=val;return val&0xff;}return 0;}
static inline u32 downA25(u8*p,u32 max){u32 val=*p;if(val){val--;*p=val;return val&0xff;}return max;}
#define H(a) (*(i16*)(p+(a)))
void *func_080A1FE8(void **out,u8*p) {
struct {u8 q[3];} mk;
u8 *owner; void *tmp; MoveA25 t;
i32 done; i32 valid; i32 i; i32 cancel; i32 none;u8*q;u8*r;
SceneContext_SetDisplayFlagAndWait(p);func_080A25DC(p);func_080A2A74(p);
{u8 *d=(u8*)SceneContext_GetDisplayRegs(p);*(u16*)&mk=63;maskA25((u16*)(d+80),(u16*)&mk);}
{u8 *n=func_080005D4(16);i32 dr=SceneContext_GetDisplayRegs(p);
*(u32*)n=0;*(u32*)(n+4)=0;*(void**)(n+8)=D_080E4FC0;ScreenFade_StateConstruct(n+12,dr);owner=n;
ScreenFade_StartTowardZero(n+12,0x889,1,1);}
attachA25(p,&owner);
p[0x216]=2;H(0x214)=0;done=0;
do {
SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
switch(H(0x214)){
case 0: none=*(u32*)owner; if((i32)((0-none)|none)>=0) H(0x214)=1;break;
case 1:
valid=0;
do {
if((u16)(SceneContext_InputGetRepeatKeys(p)&16)){u32 rr=upA25(p+0x1e4,6);p[0x1e4+HZ(rr)]=rr;SoundManager_PlaySongById(p+28,203);}
else if((u16)(SceneContext_InputGetRepeatKeys(p)&32)){u32 rr=downA25(p+0x1e4,6);p[0x1e4+HZ(rr)]=rr;SoundManager_PlaySongById(p+28,203);}
else if((u16)(SceneContext_InputGetRepeatKeys(p)&128)){p[0x1e5]=upA25(p+0x1e5,5);SoundManager_PlaySongById(p+28,203);}
else if((u16)(SceneContext_InputGetRepeatKeys(p)&64)){p[0x1e5]=downA25(p+0x1e5,5);SoundManager_PlaySongById(p+28,203);}
if(({u32 ix=p[0x1e4]+p[0x1e5]*7;u8 *vb=p+0x1b4;vb[ix];}))valid=1;
}while(!valid);
if((u16)(SceneContext_InputGetNewKeys(p)&1)){
H(0x218)=99;
for(i=1;i<=9;i++){
q=p+i*4;r=q+0x1ec;
if(*(i8*)r!=-1 && ((q[0x1ee]>>4)+HZ(i))==p[0x1e4] && ((((u32)q[0x1ef]<<28)>>28)+HZ(r))==p[0x1e5]){
{u8 a=q[0x1ed];p[0x220]=a;}{u16 b=H(0x1e2);p[0x221]=b;}{i32 c=*(i8*)r;H(0x218)=c;}break;
}}
p[0x216]=0;H(0x214)=2;
}else{
cancel=0;
if((u16)(SceneContext_InputGetNewKeys(p)&2) || (u16)(SceneContext_InputGetNewKeys(p)&8))cancel=1;
if(cancel)H(0x214)=3;
}break;
case 2:if((i8)p[0x216]==2)H(0x214)=1;break;
case 3:{u8*o=owner;i32 snd=0x889;ScreenFade_StartTowardFull(o+12,snd,1,1);}attachA25(p,&owner);H(0x214)=4;break;
case 4:none=*(u32*)owner;if((i32)((0-none)|none)>=0)done=1;break;
}
func_080A2378(p);func_080A2CDC(p);
}while(!done);
tmp=0;t.from=&tmp;*out=take4A25(&t);
if(tmp)((void(*)(void*,i32))(*(void***)tmp)[2])(tmp,3);
if(owner)((void(*)(void*,i32))(*(void***)(owner+8))[3])(owner,3);
return out;
}
