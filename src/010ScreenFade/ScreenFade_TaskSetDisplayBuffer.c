/* HMcn semantic names: generated ABI aliases */
#define ScreenFade_SetDisplayBuffer func_0800934C
#define ScreenFade_TaskSetDisplayBuffer func_08009544
#define TaskListGuard_Clear func_08009574
#define TaskListGuard_Append func_080095C8
#define DisplayBuffer_Init func_080096B8
#define IntrusiveTaskList_Append func_08009948
#define IntrusiveTaskList_Clear func_0800998C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* identical to func_080094B4 (matched), with its names changed by decomp.wtf */
#define F(p,t,o) (*(t *)((u8 *)(p)+(o)))
extern i32 func_08000528(i32);
extern void func_080004F4(void);
extern void IntrusiveTaskList_Append(i32,i32);
extern void IntrusiveTaskList_Clear(i32);
extern void func_080D2F08(void *,void *,i32);
extern i32 ScreenFade_SetDisplayBuffer(i32);
void TaskListGuard_Append(i32 a,i32 b);
void TaskListGuard_Clear(i32 a);
void *DisplayBuffer_Init(void *p);
i32 ScreenFade_TaskSetDisplayBuffer(i32 a) { return ScreenFade_SetDisplayBuffer(a+12); }
