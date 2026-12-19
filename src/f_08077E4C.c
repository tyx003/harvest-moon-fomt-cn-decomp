#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_08077E4C(void *unused, u32 x, u32 y, void *rect) {
    i32 ret = 0;
    u8 *b = (u8 *)rect;
    if (b[0x10] <= x && x <= b[0x12] && b[0x11] <= y && y <= b[0x13])
        ret = 1;
    return ret;
}
