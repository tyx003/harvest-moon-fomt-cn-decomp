/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_InputGetHeldKeys func_080088CC
#define SceneContext_InputGetNewKeys func_080088D4
#define SceneContext_InputGetRepeatKeys func_080088DC
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetTaskQueue func_08008948
#define ScreenFade_StateConstruct func_08009308
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#define ScreenFade_TaskDestroy func_080094C0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void SceneContext_UpdateFrame(void*); void SceneContext_InputUpdateKeys(void*);
u32 SceneContext_InputGetHeldKeys(void*);u32 SceneContext_InputGetNewKeys(void*);u32 SceneContext_InputGetRepeatKeys(void*);
u8 *SceneContext_GetDisplayRegs(void*);void *SceneContext_GetTaskQueue(void*);
void ScreenFade_StateConstruct(void*,void*);void ScreenFade_StartTowardZero(void*,i32,i32,i32);void ScreenFade_StartTowardFull(void*,i32,i32,i32);
void ScreenFade_TaskDestroy(void*,i32);void func_08075EEC(void*);void func_08076840(void*,i32);i32 func_0807684C(void*);
extern u8 D_080E4FC0[];
typedef struct { i32 state,aux; void *vtable; void *taskPtr; } SoundTask;
static inline void SetBlendMask(u8*q,u16*m){*m=63;*(u16*)(q+0x50)=63;}
static inline void InitSoundTask(SoundTask*c,void*q){c->state=0;c->aux=0;c->vtable=D_080E4FC0;ScreenFade_StateConstruct(&c->taskPtr,q);}
static inline void AttachToSceneQueue(void *p,SoundTask *c){((void(*)(void*,void*))(*(void**)(*(u32*)((u8*)p+8)+16)))(p,c);}
static inline void StartViewerJingle(SoundTask*c,i32 id){ScreenFade_StartTowardZero(&c->taskPtr,id,1,1);}
static inline void StopViewerJingle(SoundTask*c){ScreenFade_StartTowardFull(&c->taskPtr,0x889,1,1);}

/* func_08076600: runs the modal full-screen text viewer (entered through
 * the 0x03760-style factories). Plays the open jingle (SE 0x889) through a
 * sound task attached to the scene task queue, then scrolls the page with
 * Up/Down (held keys byte 0 bit 6/7; speed 8/64/128 in 1/16 px per frame
 * selected by the modifier bits 0/1 of held keys byte 1), turns pages with the
 * L/R repeat keys through the viewer vtable slot +0x0C, and closes on B (or
 * Select when viewer byte +0x11C is set), stopping the jingle. The loop
 * returns once the stop jingle's state word (task.state) is no longer
 * negative. Scroll position: func_0807684C/func_08076840; page
 * height comes from the viewer's layout at viewer+8. */
void func_08076600(u8 *viewer){
 u8 blendMask[4]; SoundTask task; u32 heldKeys; int max; u32 pressedKeys,keyFlags; i32 scroll;u8 closing[1];SoundTask *taskPtr;u8 *q;
 SetBlendMask(SceneContext_GetDisplayRegs(viewer),(u16*)blendMask);
 InitSoundTask(&task,SceneContext_GetDisplayRegs(viewer));{i32 id=0x889;StartViewerJingle(&task,id);}
 AttachToSceneQueue(SceneContext_GetTaskQueue(viewer),&task);
 do{closing[0]=0;}while(0);scroll=func_0807684C(viewer)<<4;taskPtr=&task;
 loop: {
 SceneContext_UpdateFrame(viewer);SceneContext_InputUpdateKeys(viewer);heldKeys=SceneContext_InputGetHeldKeys(viewer);pressedKeys=SceneContext_InputGetNewKeys(viewer);keyFlags=SceneContext_InputGetRepeatKeys(viewer);
 if((i32)((0U-(u32)task.state)|(u32)task.state)>=0){
 if(closing[0])goto done;
 if(pressedKeys&2){closing[0]=1;StopViewerJingle(&task);AttachToSceneQueue(SceneContext_GetTaskQueue(viewer),taskPtr);}
 else if(viewer[0x11c]&&(pressedKeys&4)){closing[0]=1;StopViewerJingle(&task);AttachToSceneQueue(SceneContext_GetTaskQueue(viewer),taskPtr);}
 }
 {u8 *k2;
 {u32 t=*(u8*)&heldKeys&0x40;k2=(u8*)&heldKeys;if(t){
 if(scroll>0){{u8 b[1];do{do{b[0]=k2[1];}while(0);}while(0);if(b[0]&1)scroll-=128;else if(b[0]&2)scroll-=8;else scroll-=64;}}
 if(scroll<0)scroll=0;
 func_08076840(viewer,scroll>>4);
 }else if(({u32 t2;do{t2=*(u8*)&heldKeys&0x80;}while(0);t2;})){
 {i32 h=*(i16*)(*(u32*)(*(u32*)(viewer+8)+4)+14);max=(i16)(h-160);}
 if((scroll>>4)<max){{u8*k3=(u8*)&heldKeys;if(k3[1]&1)scroll+=128;else if(k3[1]&2)scroll+=8;else scroll+=64;}}
 if((scroll>>4)>max)scroll=max<<4;
 func_08076840(viewer,scroll>>4);
 }else {u32 ra=keyFlags<<27,rb=keyFlags<<26; if((ra>>31)!=(rb>>31)){
 ((void(*)(void*,u32))(*(void**)(*(u32*)(viewer+4)+12)))(viewer,({u32 t=(keyFlags<<24)>>28;u32 one=1;one&~t;}));
 scroll=func_0807684C(viewer)<<4;
 }}
 }}
 func_08075EEC(viewer);
 goto loop;
 }
 done:
 ScreenFade_TaskDestroy(taskPtr,2);
}
