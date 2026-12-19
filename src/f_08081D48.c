#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080C797C(void *object, i32 arg);
extern u8 D_080E7118[];

void *func_08081D48(void *object, i32 arg1, u8 arg2, i32 arg3, i32 arg4, i32 arg5, i32 arg6) {
    u8 *o;
    i32 *field;
    u32 flag;
    i32 i;

    func_080C797C(object, arg1);
    o = object;
    *(u32 *)(o + 4) = (u32)D_080E7118;
    field = (i32 *)(o + 0x6A4);
    if (arg5 != 0)
        *field = 9;
    else
        *field = arg5;
    flag = 1;
    if (arg2 == 0)
        flag = (u32)((0 - arg5) | arg5) >> 31;
    *(u8 *)(o + 0x6A8) = flag;
    i = 10;
    do {
        i--;
    } while (i != -1);
    *(u32 *)(o + 0x48D8) = arg3;
    *(u32 *)(o + 0x48DC) = arg4;
    *(u32 *)(o + 0x48E0) = arg5;
    *(u32 *)(o + 0x48E4) = arg6;
    return o;
}
