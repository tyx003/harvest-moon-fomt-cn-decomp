#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080D314C(void *dst, const void *src, u32 n);

void *func_080D7540(void *arg0, i32 *arg1, void *arg2) {
    u32 sp0;
    u8 *r4p;
    u16 *r6;
    u8 *r5;
    i32 c;
    i32 r4;

    r4p = (u8 *)arg1 + 4;
    func_080D314C(&sp0, r4p, 2);
    c = *arg1;
    c = c << 1;
    r6 = (u16 *)((u8 *)arg1 + 6);
    r5 = r4p;
    c = c - 2;
    r4 = c >> 1;
    if (r4 > 0) {
        do {
            func_080D314C(r5, r6, 2);
            r6 = (u16 *)((u8 *)r6 + 2);
            r5 = r5 + 2;
            r4 -= 1;
        } while (r4 > 0);
    }
    c = *arg1;
    c = c << 1;
    c = c + 2;
    func_080D314C((u8 *)arg1 + c, arg2, 2);
    func_080D314C(arg0, &sp0, 2);
    return arg0;
}
