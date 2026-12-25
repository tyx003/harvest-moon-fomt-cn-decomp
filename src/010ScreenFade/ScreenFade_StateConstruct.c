/* HMcn semantic names: generated ABI aliases */
#define InputManager_SetRepeatDelay func_080092D0
#define ScreenFade_StateConstruct func_08009308
#define TaskListGuard_Clear func_08009574
#define OamBuffer_ResetFrame func_0800983C
#define IntrusiveTaskList_Clear func_0800998C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_08000528(i32);
extern void func_080004F4(void);
extern void IntrusiveTaskList_Clear(i32);
extern void *func_080005D4(i32);

typedef struct { void *vtable; i16 a; u32 b; u8 c; i16 d; } T09314;

void TaskListGuard_Clear(i32 a);

void *ScreenFade_StateConstruct(void **obj, void *a) {
    T09314 *p = func_080005D4(0x10);
    p->vtable = a;
    p->a = 0;
    p->b = 0;
    p->c = 0;
    p->d = 0;
    *obj = p;
    return obj;
}

void InputManager_SetRepeatDelay(u8 *obj, u16 value);

void OamBuffer_ResetFrame(u8 *obj);
