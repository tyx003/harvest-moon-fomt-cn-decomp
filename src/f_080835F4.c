#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_080005D4(i32);
extern i32 func_08081D48(i32, i32, u8, i32, i32, i32, i32);

void *func_080835F4(u8 *self, i32 *p, i32 a2, u8 a3, i32 a4, i32 a5, i32 a6, i32 a7) {
    i32 tmp;

    *(i32 *)(self + 0) = 0x080E7134;
    *(i32 *)(self + 4) = func_08081D48(func_080005D4(0x48E8), a2, a3, a4, a5, a6, a7);
    tmp = *p;
    *p = 0;
    *(i32 *)(self + 8) = tmp;
    *(i32 *)(self + 0xC) = a4;
    *(i32 *)(self + 0x10) = a5;
    *(i32 *)(self + 0x14) = a6;
    *(i32 *)(self + 0x18) = a7;
    *(i32 *)(self + 0x1C) = a2;
    return self;
}
