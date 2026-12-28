#define HarvestSpriteActor_ApplyMotionMode func_08033F14
#define HarvestSpriteActor_LookupModeAnimation func_08033FDC
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 HarvestSpriteActor_LookupModeAnimation(void);
void func_08031F44(void *obj);
void func_08031F2C(void *obj, i32 value);
void func_08032118(void *obj, i32 value, i32 flag);
void func_0803215C(void *obj);

static inline i32 abs341(i32 x) { return x < 0 ? -x : x; }
void HarvestSpriteActor_ApplyMotionMode(u8 *obj, i32 arg1, i32 arg2, i32 arg3) {
    i32 v, w;

    w = HarvestSpriteActor_LookupModeAnimation();
    if (*(u16 *)(obj + 0x22) != w) {
        func_08031F44(obj);
    }
    if (obj[0x20] != arg2) {
        func_08031F2C(obj, arg2);
    }
    obj[0x42] = (w = 0);
    switch (arg1) {
    case 0:
    case 2:
    case 3:
    case 4:
        *(i32 *)(obj + 0x18) = 0;
        *(i32 *)(obj + 0x1C) = 0;
        break;
    case 1:
        arg3 = abs341(arg3);
        switch (arg2) {
        case 0:
            *(i32 *)(obj + 0x1C) = arg3;
            *(i32 *)(obj + 0x18) = 0;
            break;
        case 1:
            *(i32 *)(obj + 0x1C) = -arg3;
            *(i32 *)(obj + 0x18) = 0;
            break;
        case 2:
            *(i32 *)(obj + 0x18) = -arg3;
            *(i32 *)(obj + 0x1C) = 0;
            break;
        case 3:
            *(i32 *)(obj + 0x18) = arg3;
            *(i32 *)(obj + 0x1C) = 0;
            break;
        }
        break;
    }
    if (arg1 != obj[0x40]) {
        w = -1;
        switch (arg1) {
        case 2:
            w = 8;
            break;
        case 3:
            w = 5;
            break;
        }
        if (w >= 0) {
            func_08032118(obj, w, 1);
        } else {
            func_0803215C(obj);
        }
    }
    obj[0x40] = arg1;
}
