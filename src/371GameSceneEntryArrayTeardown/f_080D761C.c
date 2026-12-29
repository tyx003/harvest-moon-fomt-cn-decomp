#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08000608(void *);

void func_080D761C(void *p, i32 f) {
    void *b1, *e1, *i1, *b2, *e2, *i2, *i3, *e3, *it3;
    i32 n3;

    b1 = p + 0x158;
    e1 = b1 + (*(i32 *)b1 * 8 + 4);
    i1 = b1 + 4;
    while (i1 != e1) i1 += 8;

    b2 = p + 0x14;
    e2 = b2 + (*(i32 *)b2 * 8 + 4);
    i2 = b2 + 4;
    i3 = p + 4;
    n3 = *(i32 *)p;
    while (i2 != e2) i2 += 8;

    e3 = p + (n3 * 8 + 4);
    it3 = i3;
    while (it3 != e3) it3 += 8;

    if (f & 1) func_08000608(p);
}
