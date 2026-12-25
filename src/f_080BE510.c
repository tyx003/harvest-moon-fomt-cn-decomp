/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define SoundManager_PlaySongById func_08008B74
#define SoundManager_Unresolved_08008B90 func_08008B90
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
#undef EC

extern void SceneContext_UpdateFrame(void*),SceneContext_InputUpdateKeys(void*),func_080BD974(void*);
extern void *SceneContext_GetInput(void*),*SceneContext_GetResourceQueue(void*),*SceneContext_GetTaskQueue(void*),*SceneContext_GetEvents(void*);
extern u16 *SceneContext_GetDisplayRegs(void*);
extern int func_080C0584(void*),func_08050AC0(void*),func_08050AC8(void*,void*,void*,void*,void*,void*,void*),func_08050B7C(void*);
extern void func_08050BDC(void*,u16),func_08050AE8(void*),func_08050B00(void*),func_08050B18(void*,void*),func_08050B64(void*),func_08050B70(void*);
extern void func_08050BBC(void*,void*,void*,void*,int,int,int);
extern void ScreenFade_StartTowardFull(void*,int,int,int),ScreenFade_StartTowardZero(void*,int,int,int),SoundManager_Unresolved_08008B90(void*,int),SoundManager_PlaySongById(void*,int);
extern void func_080D30CC(void*,void*,void*);
extern u8 D_081078E0[],D_081078F4[],D_081078FC[],D_08107904[],D_0810792C[],D_08107968[],D_081079CC[],D_08107A18[],D_08107A28[],D_08107A34[],D_08107A40[];
#define OBJ (*(void**)(p+0x418))
#define WORD(o) (*(i32*)(p+(o)))
#define SND (*(void**)(p+0x43c))
static inline int Busy(void *s){i32 x=*(i32*)s;return (u32)(-x|x)>>31;}
static inline int Busy2(void *s){i32 x=*(i32*)s;return (u32)(x|-x)>>31;}
#define LOOPC Busy2(SND)!=0
#define Queue(p) {void *b=SceneContext_GetTaskQueue(p);void **vt=*(void***)((u8*)b+8);func_080D30CC(b,SND,vt[4]);}
static inline void StopS(void *a){i32 id=0x889;ScreenFade_StartTowardFull((u8*)a+12,id,1,1);}
static inline void StartS(void *a){i32 id=0x889;ScreenFade_StartTowardZero((u8*)a+12,id,1,1);}
void func_080BE510(u8*p) {
u16 h;
i32 state,timer,done;u32 angle;
i32 mode,result;
state=0;timer=0;p[0x611]=0;p[0x612]=timer;done=0;angle=0x8500;
*(u16*)SceneContext_GetDisplayRegs(p)=(*(u16*)&h=0x1740);
{ void *f,*e,*d,*c,*b,*a; a=OBJ;b=SceneContext_GetInput(p);c=SceneContext_GetResourceQueue(p);d=SceneContext_GetDisplayRegs(p);e=SceneContext_GetTaskQueue(p);f=SceneContext_GetEvents(p);{void *g=p+0x57c;func_08050AC8(a,b,c,d,e,f,g);} }func_08050BDC(OBJ,func_080C0584(p));
while(!WORD(0x5a0)) {
SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);mode=func_08050AC0(OBJ);
{ void *f,*e,*d,*c,*b,*a; a=OBJ;b=SceneContext_GetInput(p);c=SceneContext_GetResourceQueue(p);d=SceneContext_GetDisplayRegs(p);e=SceneContext_GetTaskQueue(p);f=SceneContext_GetEvents(p);
{void *g=p+0x57c;result=func_08050AC8(a,b,c,d,e,f,g);} }
switch(result) {
case 0:
if(state==8) WORD(0x5a0)=1;
else {func_08050AE8(OBJ);if(state==5) { void *a;i32 t;
a=SND;
if(!Busy(a)) {{i32 id=0x889;ScreenFade_StartTowardFull((u8*)a+12,id,1,1);}Queue(p);}
while(({i32 x=*(i32*)SND;t=-x;t|=x;(u32)t>>31;})) {i32 d1,d2;SceneContext_UpdateFrame(p);func_080BD974(p);d1=state^timer;d2=d1^mode;d1=d2^done;d2=d1^angle;d1=d2^result;}
t=0;{void *s=SND;i32 id=0x889;ScreenFade_StartTowardZero((u8*)s+12,id,1,1);}Queue(p);
}}break;
case 3:
switch(mode) {
case 4:case 5:break;
default:func_08050B00(OBJ);break;
case 1:
switch(state) {
case 0:func_08050BBC(OBJ,D_081078E0,D_081078F4,D_081078FC,0,0,0);break;
case 1:func_08050B18(OBJ,D_08107904);state++;break;
case 2:func_08050B18(OBJ,D_0810792C);state++;break;
case 3:func_08050B18(OBJ,D_08107968);timer=0;state++;break;
case 4:func_08050B18(OBJ,D_081079CC);func_08050B64(OBJ);timer=0;state++;p[0x611]=0;break;
case 5:func_08050BBC(OBJ,D_08107A18,D_08107A28,D_08107A34,0,0,0);p[0x612]=0;WORD(0x5ac)=0;p[0x609]=0;p[0x60e]=1;state++;timer=0;break;
case 7:func_08050B18(OBJ,D_08107A40);state++;timer=0;break;
}break;
case 6:
switch(func_08050B7C(OBJ)){
case 1:if(state==0)state=1;else if(state==6)state=7;break;
case 2:if(state==0)state=7;else if(state==6){state=1;done=0;}break;
}break;
}break;
case 4:if(mode==5 && !done && state==4)func_08050B64(OBJ);break;
case 5:case 6:break;
}
switch(state-1) {
case 2:
if(!timer){p[0x609]=1;p[0x60e]=1;timer=1;}
SoundManager_Unresolved_08008B90(p+0x580,0xbd);break;
case 3:
if(!p[0x611])SoundManager_Unresolved_08008B90(p+0x580,0xbd);
if(timer==30){WORD(0x5ac)=1;p[0x60e]=1;}
else if(timer==60){WORD(0x5ac)=2;p[0x60e]=1;}
else if(timer==90){WORD(0x5ac)=3;p[0x60e]=1;}
else if(timer==120){p[0x611]=1;p[0x60e]=1;SoundManager_PlaySongById(p+0x580,0xc7);}
else if((u32)(timer-121)<=28){u8 b;angle=(u16)(angle+32);b=angle>>8;p[0x608]=b;}
else if(timer==150){angle=0x8500;{u8 *q=p+0x608;u32 z=0;*q=0x85;p[0x611]=z;WORD(0x5ac)=z;}p[0x60e]=1;timer=0;done=1;func_08050B70(OBJ);}
timer++;break;
case 4:
if(!p[0x612])SoundManager_Unresolved_08008B90(p+0x580,0xbd);
if(timer==0){p[0x612]=timer;WORD(0x5ac)=timer;p[0x60e]=1;}
else if(timer==30){WORD(0x5ac)=1;p[0x60e]=1;}
else if(timer==60){WORD(0x5ac)=2;p[0x60e]=1;}
else if(timer==90){WORD(0x5ac)=3;p[0x60e]=1;}
else if(timer==120){WORD(0x5ac)=2;p[0x60e]=1;}
else if(timer==150){WORD(0x5ac)=1;p[0x60e]=1;}
else if(timer==180){p[0x612]=1;p[0x60e]=1;SoundManager_PlaySongById(p+0x580,0xbc);}
else if(timer==210){func_08050B70(OBJ);timer=-1;}
timer++;break;
}
func_080BD974(p);
}
}
