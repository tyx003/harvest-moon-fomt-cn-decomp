#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0809BC64(i32 unused, i32 arg1) {
    i32 result = 1;
    switch (arg1) {
    case 5:
        result = 0;
        break;
    case 13:
        result = 1;
        break;
    case 21:
        result = 2;
        break;
    case 29:
        result = 3;
        break;
    case 37:
        result = 4;
        break;
    case 45:
        result = 5;
        break;
    }
    return result;
}
