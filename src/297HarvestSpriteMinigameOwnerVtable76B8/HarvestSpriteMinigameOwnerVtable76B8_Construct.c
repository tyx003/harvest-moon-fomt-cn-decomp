#include "prelude.h"
#undef EC

u32 InputGetPressedKeys(void);

i32 sub_08093C2C(void);

extern u8 D_080E76B8[], D_080E82E4[], D_080E82F4[];

void *func_080A365C(i32 *p, i32 *src, i32 a, i32 b)
{
    i32 v;
    p[0] = (i32)D_080E76B8;
    v = *src;
    *src = 0;
    p[1] = v;
    p[2] = a;
    p[3] = b;
    return p;
}

void *func_080A36A8(i32 *p, i32 *src, i32 a, i32 b);

void *func_080A36F4(i32 *p, i32 *src, i32 a, i32 b);
