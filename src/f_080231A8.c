#include "prelude.h"
i32 func_0802310C(void *);
void func_0802309C(void *, i32, i32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { i32 x, y; } Pair23428;
typedef struct { u32 id:10; i32 x:16; i32 y:16; } __attribute__((packed, aligned(2))) Rec08023428;

i32 func_0801FDAC(i32 arg0);
i32 sub_0809B258(void *state);
i32 sub_0809B534(void *state);
i32 Animal_GetAgeFlag(void *state);
i32 IsPregnant__C10BarnAnimal(void *state);
void func_0809B390(void *state, Pair23428 *q);
u32 func_080AB1C0(i32 arg0);

void func_080231A8(u8 *obj, Rec08023428 *rec)
{
    i32 q, rad;
    Pair23428 val;
    i32 limit;
    i32 tmp;

    if (rec->id != *(u16 *)(obj + 4))
        return;
    if ((IsPregnant__C10BarnAnimal(*(void **)(obj + 0x34)) << 0x18) != 0)
        return;
    q = sub_0809B258(*(void **)(obj + 0x34));
    rad = func_0801FDAC(q);
    {
        i32 ex = *(i16 *)(obj + 0xA);
        i32 dx = rec->x - ex;
        i32 ey = *(i16 *)(obj + 0xE);
        i32 dy = rec->y - ey;

        if (dx * dx + dy * dy > rad * rad)
            return;
    }
    if ((Animal_GetAgeFlag(*(void **)(obj + 0x34)) << 0x18) != 0) {
        limit = 0x1E;
    } else {
        tmp = sub_0809B534(*(void **)(obj + 0x34)) << 0x18;
        limit = 0x64;
        if (tmp != 0)
            limit = 0x46;
    }
    if (func_080AB1C0(0x64) >= limit)
        return;
    val.x = (i32)(u16)(((u32)q * 960 >> 8) + 0x1E0);
    func_0809B390(*(void **)(obj + 0x34), &val);
    func_0802309C(obj, func_0802310C(obj), *(u8 *)(obj + 0x20));
}
