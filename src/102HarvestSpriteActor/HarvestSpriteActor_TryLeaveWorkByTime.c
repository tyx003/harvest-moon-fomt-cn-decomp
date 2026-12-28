#define HarvestSpriteActor_ApplyMotionMode func_08033F14
#define HarvestSpriteActor_TryLeaveWorkByTime func_080346D4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u16 x, y; } Pair9A;
typedef struct { i16 x, y; } PosPair;

void func_08009AE4(Pair9A *p);
void func_08009AF0(Pair9A *p);
void func_0801FC0C(void *arg0, i32 arg1, i32 arg2, i32 arg3);
void func_0809E3CC(i32 arg0, u8 arg1);
void func_0809E234(i32 arg0, void *out);
void HarvestSpriteActor_ApplyMotionMode(void *obj, i32 arg1, i32 arg2, i32 arg3);
void *func_080D30C8(void *arg0, i32 arg1);

i32 HarvestSpriteActor_TryLeaveWorkByTime(void *arg0) {
    PosPair sp0;
    PosPair sp4;
    i32 sp8;
    u32 *vt;
    i32 val;
    u16 h;
    u32 t;
    u32 calc;
    i32 v;
    i16 angle;
    i32 mode;

    vt = *(u32 **)arg0;
    val = *(i32 *)(vt[0] + 0x144);
    h = *(u16 *)(func_080D30C8(vt, val) + 0xA);
    t = ((u32)h << 27) >> 27;
    if (t > 5) {
        calc = (t - 6) * 60 + (((u32)h << 21) >> 26);
        if (calc < (u32)(*(u8 *)((i32)arg0 + 0x30) + 0x385)) {
            goto ret_zero;
        }
    }
    v = *(u16 *)((i32)arg0 + 4);
    if (v != 0x11) {
        if (v > 0x11) {
            if (v == 0x25) {
                func_08009AE4((Pair9A *)&sp0);
                func_0801FC0C(arg0, 2, sp0.x, sp0.y);
            }
        }
    } else {
        func_08009AF0((Pair9A *)&sp4);
        func_0801FC0C(arg0, 2, sp4.x, sp4.y);
    }
    func_0809E3CC(*(i32 *)((i32)arg0 + 0x38), *(u8 *)((i32)arg0 + 0x30));
    func_0809E234(*(i32 *)((i32)arg0 + 0x34), &sp8);
    angle = *(i16 *)((i32)arg0 + 0xA);
    if (angle == 0x168) {
        mode = 1;
    } else if (angle <= 0x167) {
        mode = 3;
    } else {
        mode = 2;
    }
    HarvestSpriteActor_ApplyMotionMode(arg0, 1, mode, 0x8000);
    return 1;
ret_zero:
    return 0;
}
