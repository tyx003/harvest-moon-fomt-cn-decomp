/* HMcn semantic names: generated ABI aliases */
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

extern u8 D_0810756C[],D_081075BC[],D_08107620[],D_08107630[],D_0810755C[];
i32 func_08050AC0(void*); i32 func_08050AC8(void*,i32,i32,i32,i32,i32,void*);
i32 SceneContext_GetInput(void*); i32 SceneContext_GetResourceQueue(void*); i32 SceneContext_GetDisplayRegs(void*); i32 SceneContext_GetTaskQueue(void*); i32 SceneContext_GetEvents(void*);
void func_08050AE8(void*); void func_08050B00(void*); void func_08050B64(void*); void func_08050B70(void*); void func_08050B18(void*,void*); i32 func_08050B7C(void*); void func_08050BBC(void*,void*,void*,void*,i32,i32,i32);
void func_080B9FA8(void*,i32); void func_080B4D4C(void*);
#define P (*(void**)(scene+0x718))
/* Advances the scene's dialogue choices and timed message transitions. */
i32 func_080B9CF8(u8 *scene,i32 dialogueTimer) {
i32 dialogueState,a,b,c,d,e; void *dialogueController; void *inputState; i32 zeroArg; i32 nextStep;
dialogueState=func_08050AC0(P); dialogueController=P;
a=SceneContext_GetInput(scene); b=SceneContext_GetResourceQueue(scene); c=SceneContext_GetDisplayRegs(scene); d=SceneContext_GetTaskQueue(scene); e=SceneContext_GetEvents(scene);
inputState=scene+0x708;
switch(func_08050AC8(dialogueController,a,b,c,d,e,inputState)) {
case 0:
if(scene[0xB34]) *(i32*)(scene+0xB14)=2;
else if(scene[0xB3C]!=3 || scene[0xB3B]>179) func_08050AE8(P);
break;
case 3:
switch(dialogueState) {
default: func_08050B00(P); break;
case 1:
if(scene[0xB3C]==4 && *(i32*)(scene+0x84)>0) func_08050B64(P);
if(scene[0xB3C]==5 && *(i32*)(scene+0x84)==0) func_08050B64(P);
func_080B9FA8(scene,scene[0xB3C]); break;
case 4: case 5:
nextStep=scene[0xB3C]+1; zeroArg=0; scene[0xB3C]=nextStep;
if((u8)nextStep==6) func_08050BBC(P,D_08107620,D_08107630,D_0810755C,zeroArg,zeroArg,zeroArg);
break;
case 6:
switch(func_08050B7C(P)) {
case 1:
switch(*(i32*)(scene+0xB18)) {
case 0: func_08050B18(P,D_0810756C); break;
case 1: func_08050B18(P,D_0810756C+0x1C); break;
case 2: func_08050B18(P,D_0810756C+0x38); break;
}
func_08050B64(P); dialogueTimer=0; break;
case 2: scene[0xB3C]=1; scene[0xB33]=1; break;
} break;
}
case 1: case 2: case 4: case 5: case 6:
if(dialogueTimer<120) ++dialogueTimer;
if(dialogueTimer==120) { *(i32*)(scene+0xB50)=1; dialogueTimer=122; func_08050B70(P); func_08050B18(P,D_081075BC); func_08050B64(P); }
if((u32)(dialogueTimer-122)<90) ++dialogueTimer;
if(dialogueTimer==212) { *(i32*)(scene+0xB50)=0; dialogueTimer=121; func_08050B70(P); func_08050B00(P); scene[0xB33]=0; scene[0xB34]=1; }
break;
}
func_080B4D4C(scene); return dialogueTimer;
}
