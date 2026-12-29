/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#define SoundManager_PlaySongById func_08008B74
#define ScreenFade_StartTowardZero func_08009354
#define ScreenFade_StartTowardFull func_08009380
#include "prelude.h"
/* ABI: func_080B05FC full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_080B05FC();
/* ABI: func_080B1B48 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_080B1B48();
/* ABI: the C definition takes (void), but this ROM caller passes an ignored
   scene pointer in r0. */
void func_080AE0F8(void *);
void SoundManager_PlaySongById(void *, u16);
void func_080AF24C(void *);
i32 func_08050AC8(void *, i32, i32, i32, i32, i32, i32);
void func_080B17C8(void *);
void func_080B1768(void *);
void func_080B1584(void *);
void func_080B04E4(void *);
void func_080B03F4(void *);
void func_080AE2CC(void *);
void func_080AE208(void *);
void SceneContext_UpdateFrame(void *);
#undef EC

void ScreenFade_StartTowardZero(void*,i16,i32,i32);void ScreenFade_StartTowardFull(void*,i16,i32,i32);
extern u8 *SceneContext_GetDisplayRegs(),*SceneContext_GetTaskQueue(),*SceneContext_GetResourceQueue(),*SceneContext_GetEvents(),*SceneContext_GetInput();
static inline void AttachToSceneQueue(u8 *p,u8 **slot){void (**v)(void*,void*);v=*(void(***)(void*,void*))(p+8);v[4](p,*slot);}
static inline void SetBlendMask(u8 *p,u16 *tmp,u16 v){*(volatile u16*)tmp=v;*(u16*)(p+80)=v;}
static inline int busyval(i32 v){return ((-v)|v)<0;}
static inline int busy(u8 *p){return busyval(*(i32*)p);}
static inline void StartSceneSe(u8 *p,i32 id){ScreenFade_StartTowardZero(p+12,id,1,1);}
static inline void StopSceneSe(u8 *p,i32 id){ScreenFade_StartTowardFull(p+12,id,1,1);}
static inline int busy2(u8 *p){i32 v,n;v=*(i32*)p;n=-v;v|=n;return v<0;}

/* func_080ADF1C: runs the minigame scene to completion (called through the
 * RunMinigameScene factory). Plays the scene jingle (SE 2185) through the
 * sound-effect actor at scene+0x43C and attaches it to the scene task queue,
 * sets the blend mask (display reg +0x50 = 63), initialises the scene and
 * starts BGM 34. Then pumps the state machine at scene+0x838 each frame
 * (0: the five-slot minigame round, 1: the "Cleared with N points" message,
 * 2-4: further states) until state 5 is reached. Afterwards it keeps updating
 * the dialog window (handle at scene+0x418) every frame until the jingle
 * actor's state word is no longer negative. The trailing frame.owner stores
 * are the inlined destructor of the local guard that watched *out (always
 * empty here): *out is cleared and returned. */
void *func_080ADF1C(void **out,u8 *scene){
i32 sign,word; struct {u16 mask;void *owner[3];} frame;void **windowSlot;void **owner;void **owner2;u8 **seSlot;void *window,*input,*sprites,*display,*taskQueue,*events;
func_080AE0F8(scene);{u8 *q;q=SceneContext_GetDisplayRegs(scene);SetBlendMask(q,&frame.mask,63);}
{u8 **seSlot;seSlot=(u8**)(scene+1084);StartSceneSe(*seSlot,2185);
AttachToSceneQueue(SceneContext_GetTaskQueue(scene),seSlot);}
func_080B03F4(scene);func_080B04E4(scene);func_080AE208(scene);func_080AE2CC(scene);SoundManager_PlaySongById(scene+2060,34);
{u32 state;state=*(u32*)(scene+2104);owner=frame.owner;owner2=frame.owner+1;
if(state!=5) do{
SceneContext_UpdateFrame(scene);
switch(*(u32*)(scene+2104)){
case 0:func_080B05FC(scene);break;
case 1:func_080B1584(scene);break;
case 2:func_080B1768(scene);break;
case 3:func_080B17C8(scene);break;
case 4:func_080B1B48(scene);break;
}}while(*(u32*)(scene+2104)!=5);}
{u8 **seSlot;seSlot=(u8**)(scene+1084);
if(!busy(*seSlot)){StopSceneSe(*seSlot,2185);AttachToSceneQueue(SceneContext_GetTaskQueue(scene),seSlot);}}
seSlot=(u8**)(scene+1084);
word = *(i32*)*seSlot; sign = -word; sign |= word; if(sign<0){u8 *sound;windowSlot=(void**)(scene+1048);sound=scene+2064;do{
SceneContext_UpdateFrame(scene);
window=*windowSlot;input=SceneContext_GetInput(scene);sprites=SceneContext_GetResourceQueue(scene);display=SceneContext_GetDisplayRegs(scene);taskQueue=SceneContext_GetTaskQueue(scene);events=SceneContext_GetEvents(scene);
func_08050AC8(window,(i32)input,(i32)sprites,(i32)display,(i32)taskQueue,(i32)events,(i32)sound);func_080AF24C(scene);
word = *(i32*)*(u8**)(scene+1084); sign = -word; sign |= word;}while(sign<0);}
frame.owner[0]=0;frame.owner[1]=owner;owner2[1]=0;*owner=0;*out=0;
if(frame.owner[0]){u8 *q;q=frame.owner[0];((void(*)(void*,int))(*(void***)q)[2])(q,3);}
return out;
}
