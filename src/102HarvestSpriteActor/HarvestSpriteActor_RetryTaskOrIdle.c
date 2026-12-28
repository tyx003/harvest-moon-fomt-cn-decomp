#define HarvestSpriteActor_TestTaskRetryThreshold func_08033684
#define HarvestSpriteActor_ApplyMotionMode func_08033F14
#define HarvestSpriteActor_TryAssignTaskTarget func_08033FF4
#define HarvestSpriteActor_RetryTaskOrIdle func_0803406C
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 HarvestSpriteActor_TestTaskRetryThreshold(void);
i32 HarvestSpriteActor_TryAssignTaskTarget(void *a);
void func_0809DD74(void *a);
i32 func_0809E094(void *a);
i32 func_0809E0A4(void *a, i32 b);
void func_0809E210(void *a, u32 *b);
void HarvestSpriteActor_ApplyMotionMode(void *a, i32 b, u8 c, i32 d);
i32 func_080AB1C0(i32 x);

void HarvestSpriteActor_RetryTaskOrIdle(void *arg0) {
    u32 sp0;
    void *r4;
    i32 t, u, v;
    u32 w;
    u16 x;
    func_0809DD74(*(void **)((u8 *)arg0 + 0x34));
    if (((HarvestSpriteActor_TestTaskRetryThreshold() << 0x18) == 0) || ((HarvestSpriteActor_TryAssignTaskTarget(arg0) << 0x18) == 0)) {
        x = (u16)func_080AB1C0(0xB4);
        sp0 = (sp0 & 0xFFFF0000) | x;
        sp0 = sp0 & 0xFF00FFFF;
        r4 = *(void **)((u8 *)arg0 + 0x34);
        t = func_0809E094(r4);
        u = func_0809E0A4(r4, t);
        v = 0x100 - u;
        w = func_080AB1C0(v);
        w = w >> 6;
        w = w + 2;
        w = w << 24;
        sp0 = (sp0 & 0x00FFFFFF) | w;
        func_0809E210(*(void **)((u8 *)arg0 + 0x34), &sp0);
        HarvestSpriteActor_ApplyMotionMode(arg0, 0, *(u8 *)((u8 *)arg0 + 0x20), 0);
    }
}
