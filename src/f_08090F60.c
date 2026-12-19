#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08090F60(i32 arg0, u32 arg1, i32 arg2) {
    u32 v = arg1 & 7;
    i32 m = 0;
    i32 res = 0;

    switch (arg2) {
    case 0x12: m = 1; break;
    case 0x13: m = 2; break;
    case 0x14: m = 3; break;
    case 0x15: m = 4; break;
    case 0x1C: m = 7; break;
    }
    if (v == m) res = 1;
    else if (v > m) res = 2;
    else if (v < m) res = 3;
    return res;
}
