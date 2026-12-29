/* HMcn semantic names: generated ABI aliases */
#define SceneContext_UpdateFrame func_080087D0
#define SceneContext_InputUpdateKeys func_080088C0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Message fragments for the results line, in the game's text encoding:
 * D_08107FB8 = 6-byte control-code prefix, D_08107FC0 = " Cleared with ",
 * D_08107FD0 = " points.". */
extern u32 D_08107A5C[];extern u8 D_08107A68[];
void func_0804E98C(i32,void*,i32);void func_080D314C(void*,void*,i32);
/* StringAppend: copies src onto the end of dst (from dst's NUL). */
void func_080D3294(void*,void*);
void SceneContext_UpdateFrame(void*);
void SceneContext_InputUpdateKeys(void*);
/* Scene accessors used to build the window-update argument bundle
 * (input, sprite list, display registers, transfer queue, event queue);
 * the sound object lives at scene+1404. */
void *SceneContext_GetInput(void*);
void *SceneContext_GetResourceQueue(void*);
u16 *SceneContext_GetDisplayRegs(void*);
i32 SceneContext_GetTaskQueue(void*);
i32 SceneContext_GetEvents(void*);
/* Message-window API, each taking the window handle pointer:
 * func_08050BE8 clears the window-visible flag, func_08050AC0 reads the
 * window state, func_08050AC8 runs the window state machine (see
 * sub_0804F7B8) and returns the new state, func_08050AE8 opens the window,
 * func_08050B18 sets its text, func_08050B64 clears the auto-advance flag,
 * func_08050B70 sets it, func_08050B00 requests a close.
 * func_080BD974 is the scene's per-frame sprite update. */
void func_08050BE8(void*);
i32 func_08050AC0(void*);
u32 func_08050AC8(void*,void*,void*,void*,i32,i32,void*);
void func_08050AE8(void*);
void func_08050B18(void*,void*);
void func_08050B64(void*);
void func_08050B70(void*);
void func_08050B00(void*);
void func_080BD974(void*);
typedef struct {u32 word;u16 half;} TextChunk;
/* Copies the 6-byte control-code prefix (word + halfword). */
static inline void Copy6(void*out,void*src){TextChunk*a,*b;a=out;b=src;a->word=b->word;a->half=b->half;}
/* Runs the message window of scene p (handle at p+1048) for one frame and
 * returns the new window state. */
static inline u32 UpdateWindow(u8*p,void**handle){void *win,*input,*sprites;u16*display;i32 queue,events;u8 *sound;win=*handle;input=SceneContext_GetInput(p);sprites=SceneContext_GetResourceQueue(p);display=SceneContext_GetDisplayRegs(p);queue=SceneContext_GetTaskQueue(p);events=SceneContext_GetEvents(p);sound=p+1404;return func_08050AC8(win,input,sprites,display,queue,events,sound);}
/* Minigame results message state (runs while scene+1440 == 1): builds
 * "<control codes> Cleared with <score> points." from the score byte at
 * scene+1536, shows it in the scene's message window, and ends the state
 * (scene+1440 = 2) once the window closes - after a button press, or
 * automatically once 120 frames have passed since the text appeared. */
void func_080BEB28(u8*p){
 u8 number[8];u8 headCopy[10];u8 midCopy[18] __attribute__((aligned(4)));u32 text[9];u16 tile;
i32 textPending,frames;u16 *tileValue;
struct {int unused;} unusedLocal;
 i32 prevState;u32 winState;u16 *tileSlot;void **winHandle;
 func_0804E98C(p[1536],number,0);
 func_080D314C(headCopy,D_08107A5C,10);func_080D314C(midCopy,D_08107A68,18);
 memcpy(text,D_08107A5C,10);memcpy(text,D_08107A5C,10);
 func_080D3294(text,number);func_080D3294(text,D_08107A68);
 textPending=1;frames=0;
 tileSlot=SceneContext_GetDisplayRegs(p);tileValue=&tile;*tileValue=0x1740;*tileSlot=*tileValue; /* hide the window box's map entry */
 winHandle=(void**)(p+1048);func_08050BE8(*winHandle);UpdateWindow(p,winHandle);func_080BD974(p);
 while(*(i32*)(p+1440)==1){
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 winHandle=(void**)(p+1048);prevState=func_08050AC0(*winHandle);winState=UpdateWindow(p,winHandle);
 switch(winState){
 case 0:if(!textPending)*(i32*)(p+1440)=2;else func_08050AE8(*(void**)(p+1048));break;
 case 3:if(prevState==1){func_08050B18(*(void**)(p+1048),(u8 *)text);func_08050B64(*(void**)(p+1048));textPending=0;}break;
 case 1:case 2:case 4:case 5:case 6:default:break;
 }
 if(!textPending){frames++;if(frames>120){func_08050B70(*(void**)(p+1048));func_08050B00(*(void**)(p+1048));}}
 func_080BD974(p);
 }
}
