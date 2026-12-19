#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_0800DB10(i32);

i32 func_0809BB98(i32 unused, i32 arg1) {
    switch (func_0800DB10(arg1)) {
    case 5:
    case 13:
    case 21:
    case 29:
    case 37:
    case 45:
        return 1;
    default:
        return 0;
    }
}
