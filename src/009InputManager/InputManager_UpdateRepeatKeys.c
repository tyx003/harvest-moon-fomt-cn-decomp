/* HMcn semantic names: generated ABI aliases */
#define InputManager_UpdateNewKeys func_08009198
#define InputManager_UpdateRepeatKeys func_08009270
#define TaskListGuard_Append func_080095C8
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_08000528(i32);
extern u16 func_080004F4(i32);
extern void IntrusiveTaskList_Append(i32, i32);

static inline u32 maskInterrupts(u16 mask) {
    return mask & func_08000528(mask);
}

static inline void restoreInterrupts(volatile u16 *p) {
    u16 v = *p;
    if (v)
        func_080004F4(v);
}

void TaskListGuard_Append(i32 a, i32 b);

extern i32 InputManager_UpdateNewKeys(u16 *);

u32 InputManager_UpdateRepeatKeys(u16 *p) {
    u32 newMask = InputManager_UpdateNewKeys(p);
    u32 mask = p[0];
    u32 a = p[6];
    u32 b = p[5];
    u32 result = 0;
    u32 bit = 0x200;
    i16 *slot = (i16 *)(p + 16);
    i32 v;
    do {
        if (mask & bit) {
            if ((newMask & bit) == 0) {
                v = *slot;
                if (v != b) {
                    v = v + 1;
                } else {
                    result |= bit;
                    v = v - a;
                }
            } else {
                result |= bit;
                v = 0;
            }
            *slot = v;
        }
        slot--;
        bit >>= 1;
    } while (bit != 0);
    p[4] = result;
    return result;
}
