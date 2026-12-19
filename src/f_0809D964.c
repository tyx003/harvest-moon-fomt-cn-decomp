#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_0800F90C(void *, i32);
extern i32 func_0800B524(void *, i32);
i32 func_0809D964(void *unused, i32 selector, u8 *base)
{
    i32 found = 0;
    i32 index = 0x51;
    switch (selector) {
    case 4: index = 5; break;
    case 5: index = 13; break;
    case 6: index = 21; break;
    case 7: index = 29; break;
    case 8: index = 37; break;
    case 9: index = 45; break;
    }
    if (index <= 0x50) {
        if (func_0800F90C(base + 0x1C38, index) != -1)
            found = 1;
        if (func_0800B524(base + 0x380, index) != -1)
            found = 1;
    }
    return found;
}
