#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 InputGetPressedKeys(void);

i32 sub_08093C2C(void);

extern u8 D_080E82D4[], D_080E82E4[], D_080E76D8[];

void *func_080A365C(i32 *p, i32 *src, i32 a, i32 b);

void *func_080A36A8(i32 *p, i32 *src, i32 a, i32 b);

void *func_080A36F4(i32 *p, i32 *src, i32 a, i32 b)
{
    i32 v;
    p[0] = 0x080E76D8;
    v = *src;
    *src = 0;
    p[1] = v;
    p[2] = a;
    p[3] = b;
    return p;
}
