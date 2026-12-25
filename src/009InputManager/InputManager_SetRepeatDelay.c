/* HMcn semantic names: generated ABI aliases */
#define InputManager_SetRepeatDelay func_080092D0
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

void TaskListGuard_Clear(i32 a);

void InputManager_SetRepeatDelay(u8 *obj, u16 value) {
    u16 mask = *(u16 *)obj;
    u32 bit = 0x200;
    u16 *v = (u16 *)obj + 0x10;
    i32 diff = value - *(u16 *)(obj + 0xA);
    do {
        if (mask & bit)
            *v = *v + diff;
        v--;
        bit >>= 1;
    } while (bit);
    *(u16 *)(obj + 0xA) = value;
}

void OamBuffer_ResetFrame(u8 *obj);
