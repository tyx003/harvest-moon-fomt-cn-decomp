#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0804E81C(u16 *dst, u16 tile, u32 w, u32 h, u16 pal, i32 stride) {
    u16 *row = dst;
    u32 y, x;
    for (y = 0; y < h; y++) {
        for (x = 0; x < w; x++) {
            *dst++ = tile++ | (pal << 12);
        }
        row += stride;
        dst = row;
    }
}
