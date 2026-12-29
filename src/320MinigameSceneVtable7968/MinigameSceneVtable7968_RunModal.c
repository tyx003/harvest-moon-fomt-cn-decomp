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
/* ABI: func_080BCA98 full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_080BCA98();
/* ABI: the C definition takes (void), but this ROM caller passes an ignored
   scene pointer in r0. */
void func_080BC8F0(void *);
void ScreenFade_StartTowardFull(void *, i16, i32, i32);
void ScreenFade_StartTowardZero(void *, i16, i32, i32);
void SoundManager_PlaySongById(void *, u16);
void func_080BD974(void *);
void func_080BF190(void *);
void func_080BED74(void *);
void func_080BED18(void *);
void func_080BEB28(void *);
void func_080BE510(void *);
void func_080BE470(void *);
void func_080BE390(void *);
void func_080BC9E0(void *);
i32 func_08050AC8(void *, i32, i32, i32, i32, i32, i32);
void SceneContext_UpdateFrame(void *);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 *SceneContext_GetDisplayRegs(),*SceneContext_GetTaskQueue(),*SceneContext_GetResourceQueue(),*SceneContext_GetEvents(),*SceneContext_GetInput();
static inline void AttachToSceneQueue(u8 *p,u8 **slot){void (**v)(void*,void*);v=*(void(***)(void*,void*))(p+8);v[4](p,*slot);}
static inline void SetBlendMask(u8 *p,u16 *tmp,u16 v){*(volatile u16*)tmp=v;*(u16*)(p+80)=v;}
static inline int busy(u8 *p){i32 v;v=*(i32*)p;return ((-v)|v)<0;}

/* func_080BC714: twin of MinigameSceneMain - the second minigame scene's
 * main loop (run through the RunMinigameScene2 factory). Plays the scene
 * jingle (SE 2185) through the sound-effect actor at scene+0x43C and attaches
 * it to the scene task queue, sets the blend mask (display reg +0x50 = 63),
 * initialises the scene and starts BGM 34 (music player at scene+0x578). Then
 * pumps the state machine at scene+0x5A0 each frame (0: this scene's round,
 * 1: its "Cleared with N points" message, 2-4: further states) until state 5.
 * Afterwards it keeps updating the dialog window (handle at scene+0x418)
 * every frame until the jingle actor's state word is no longer negative. The
 * trailing frame.owner stores are the inlined destructor of the local guard
 * that watched *out (always empty here): *out is cleared and returned. */
void *func_080BC714(void **out,u8 *scene){
struct {u16 mask;void *owner[3];} frame;void **windowSlot;void **owner;void **owner2;u8 **seSlot;void *window,*input,*sprites,*display,*taskQueue,*events;
func_080BC8F0(scene);{u8 *q;q=SceneContext_GetDisplayRegs(scene);SetBlendMask(q,&frame.mask,63);}
{u8 **seSlot;seSlot=(u8**)(scene+1084);{u8*q;i32 id;q=*seSlot;id=2185;q+=12;ScreenFade_StartTowardZero(q,id,1,1);}
AttachToSceneQueue(SceneContext_GetTaskQueue(scene),seSlot);}
func_080BE390(scene);func_080BE470(scene);func_080BC9E0(scene);func_080BCA98(scene);SoundManager_PlaySongById(scene+1400,34);
{u32 state;state=*(u32*)(scene+1440);owner=frame.owner;owner2=frame.owner+1;
if(state!=5) do{
SceneContext_UpdateFrame(scene);
switch(*(u32*)(scene+1440)){
case 0:func_080BE510(scene);break;
case 1:func_080BEB28(scene);break;
case 2:func_080BED18(scene);break;
case 3:func_080BED74(scene);break;
case 4:func_080BF190(scene);break;
}}while(*(u32*)(scene+1440)!=5);}
{u8 **seSlot;seSlot=(u8**)(scene+1084);
if(!busy(*seSlot)){{u8*q;i32 id;q=*seSlot;id=2185;q+=12;ScreenFade_StartTowardFull(q,id,1,1);}AttachToSceneQueue(SceneContext_GetTaskQueue(scene),seSlot);}}
seSlot=(u8**)(scene+1084);
{i32 busyBits; {i32 v=*(i32*)*seSlot; busyBits=-v; busyBits|=v;} if(busyBits<0){u8 *sound;windowSlot=(void**)(scene+1048);sound=scene+1404;do{
SceneContext_UpdateFrame(scene);
window=*windowSlot;input=SceneContext_GetInput(scene);sprites=SceneContext_GetResourceQueue(scene);display=SceneContext_GetDisplayRegs(scene);taskQueue=SceneContext_GetTaskQueue(scene);events=SceneContext_GetEvents(scene);
func_08050AC8(window,(i32)input,(i32)sprites,(i32)display,(i32)taskQueue,(i32)events,(i32)sound);func_080BD974(scene);
{i32 v=**(i32**)(scene+1084); busyBits=-v; busyBits|=v;}}while(busyBits<0);}}
frame.owner[0]=0;frame.owner[1]=owner;owner2[1]=0;*owner=0;*out=0;
if(frame.owner[0]){u8 *q;q=frame.owner[0];((void(*)(void*,int))(*(void***)q)[2])(q,3);}
return out;
}
