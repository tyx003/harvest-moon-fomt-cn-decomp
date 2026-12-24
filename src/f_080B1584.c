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

/* Builds the results message, updates the scene window, and advances its timeout on states 1 through 6. */

extern u32 D_0810732C[];extern u8 D_08107338[];
void func_0804E98C(i32,void*,i32);void func_080D314C(void*,void*,i32);

void func_080D3294(void*,void*);
void SceneContext_UpdateFrame(void*);
void SceneContext_InputUpdateKeys(void*);

void *SceneContext_GetInput(void*);
void *SceneContext_GetResourceQueue(void*);
u16 *SceneContext_GetDisplayRegs(void*);
i32 SceneContext_GetTaskQueue(void*);
i32 SceneContext_GetEvents(void*);

void func_08050BE8(void*);
i32 func_08050AC0(void*);
u32 func_08050AC8(void*,void*,void*,void*,i32,i32,void*);
void func_08050AE8(void*);
void func_08050B18(void*,void*);
void func_08050B64(void*);
void func_08050B70(void*);
void func_08050B00(void*);
void func_080AF24C(void*);
typedef struct {u32 word;u16 half;} TextChunk;

static inline void Copy6(void*out,void*src){TextChunk*a,*b;a=out;b=src;a->word=b->word;a->half=b->half;}

static inline u32 UpdateWindow(u8*p,void**handle){void *win,*input,*sprites;u16*display;i32 queue,events;u8 *sound;win=*handle;input=SceneContext_GetInput(p);sprites=SceneContext_GetResourceQueue(p);display=SceneContext_GetDisplayRegs(p);queue=SceneContext_GetTaskQueue(p);events=SceneContext_GetEvents(p);sound=p+0x810;return func_08050AC8(win,input,sprites,display,queue,events,sound);}

void func_080B1584(u8*p){
 u8 number[8];u8 headCopy[10];u8 midCopy[18] __attribute__((aligned(4)));u32 text[9];u16 tile;
i32 textPending,frames;u16 *tileValue;
struct {int unused;} unusedLocal;
 i32 prevState;u32 winState;u16 *tileSlot;void **winHandle;
 func_0804E98C(p[0x90E],number,0);
 func_080D314C(headCopy,D_0810732C,10);func_080D314C(midCopy,D_08107338,18);
 memcpy(text,D_0810732C,10);memcpy(text,D_0810732C,10);
 func_080D3294(text,number);func_080D3294(text,D_08107338);
 textPending=1;frames=0;
 tileSlot=SceneContext_GetDisplayRegs(p);tileValue=&tile;*tileValue=0x1740;*tileSlot=*tileValue; 
 winHandle=(void**)(p+1048);func_08050BE8(*winHandle);UpdateWindow(p,winHandle);func_080AF24C(p);
 while(*(i32*)(p+0x838)==1){
 SceneContext_UpdateFrame(p);SceneContext_InputUpdateKeys(p);
 winHandle=(void**)(p+1048);prevState=func_08050AC0(*winHandle);winState=UpdateWindow(p,winHandle);
 switch(winState){
 case 0:if(!textPending)*(i32*)(p+0x838)=2;else func_08050AE8(*(void**)(p+1048));break;
 case 3:if(prevState==1){func_08050B18(*(void**)(p+1048),(u8 *)text);func_08050B64(*(void**)(p+1048));textPending=0;}
 case 1:case 2:case 4:case 5:case 6:
 frames++;if(frames>120){func_08050B70(*(void**)(p+1048));func_08050B00(*(void**)(p+1048));}break;
 default:break;
 }

 func_080AF24C(p);
 }
}
