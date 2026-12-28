#define HarvestSpriteActor_TestTaskRetryThreshold func_08033684
#define HarvestSpriteActor_ComputeTaskMoveSpeed func_080336A8
#define HarvestSpriteController_StartTaskEffect func_08034990
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define F(p,t,o) (*(t*)((u8*)(p)+(o)))
static inline u32 mulLocal(u32 a,u32 b){return a*b;}
i32 HarvestSpriteActor_ComputeTaskMoveSpeed(i32 x);
u32 func_080AB1C0(i32);
i32 HarvestSpriteActor_TestTaskRetryThreshold(i32 x){u32 v=func_080AB1C0(512);i32 n=0;if(v<(u32)(x+256))n=1;return n;}
void *func_080D30CC(void*,i32,void*);
void *func_08033594(void *out,void *p,i32 x);
extern u16 D_080F153C[];
void func_0805E5A4(void*,i32);
void HarvestSpriteController_StartTaskEffect(u8 *p,i32 i,i32 x,i32 y);
