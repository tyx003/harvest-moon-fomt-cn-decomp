/* HMcn semantic names: generated ABI aliases */
#define ScreenFade_StartTowardFull func_08009380
#define TaskListGuard_Append func_080095C8
#define IntrusiveTaskList_Append func_08009948
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_08000528(i32);
extern void func_080004F4(void);
extern void IntrusiveTaskList_Append(i32, i32);

static inline u32 maskInterrupts(u16 mask) {
    return mask & func_08000528(mask);
}

void TaskListGuard_Append(i32 a, i32 b);

typedef struct {
    void *self;
    i16 hp;
    i32 value;
    u8 flag;
    u16 timer;
} Attr;

void ScreenFade_StartTowardFull(Attr *a, i16 arg1, i32 arg2, i32 arg3) {
    Attr *p = a->self;
    i32 v = arg1;
    i32 f;
    if (v < 0)
        v = -v;
    f = ((u32)(-arg3) | arg3) >> 31;
    p->hp = v;
    p->value = arg2;
    p->flag = f;
    p->timer = 0;
}

void StartSoundEffect(Attr *a, i16 arg1, i32 arg2, i32 arg3);
