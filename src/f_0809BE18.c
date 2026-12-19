#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_08103718[];

i32 func_0809BE18(i32 arg0, i32 arg1) {
    u8 *base = (u8 *)arg0;
    i32 res = 0;
    u8 *flagp = base + arg1;
    if (*flagp != 0) {
        u8 *mid = base + 0xC;
        u8 *countp = mid + arg1;
        u8 *maxp = D_08103718 + arg1;
        if (*countp < *maxp) {
            *countp = *countp + 1;
        } else {
            u8 *otherp;
            *flagp = 0;
            otherp = base + 6;
            otherp = otherp + arg1;
            *otherp = 1;
            res = 1;
        }
    }
    return res;
}
