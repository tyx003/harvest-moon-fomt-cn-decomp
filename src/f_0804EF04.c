#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_0804EF04(void *arg0) {
    u8 *p;
    i32 result;
    u8 v;
    u8 r;

    p = (u8 *)arg0;
    result = 0;
    if (p[8] != 0) {
        v = p[4];
        r = v;
        if (v != 0) {
            r = 1;
        }
        if (r - v + v != 0) {
            result = 1;
        }
    }
    return result;
}
