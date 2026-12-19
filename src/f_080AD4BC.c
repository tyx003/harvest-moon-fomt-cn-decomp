#include "prelude.h"
#undef EC

i32 func_0803A638(i32, i32, i32, i32, i32);
u8 *func_080A40D0(i32);
i32 sub_080005E8(i32);
i32 func_080CF560(i32);
void *func_080AC424(i32, i32 *);
void CollisionMap_SweepRect(void *, void *, i32 *, i32 *, i32 *, i32 *);

i32 func_080AD4BC(i32 unused, i32 a) {
    u8 *p = func_080A40D0(func_0803A638(a, 1, 0, 0, 0));
    return *(u16 *)(p + 0x22) * 8;
}

void *func_080AD15C(void **out);

void func_080AB5D8(void *p);
