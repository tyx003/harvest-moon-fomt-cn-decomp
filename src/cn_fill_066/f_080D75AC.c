#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080D314C(void *dst, const void *src, u32 n);

void *func_080D75AC(void *arg0, u8 *obj, void *arg2) {
    u32 sp0;
    u8 *r5;
    u16 *r6;
    u8 *r1p;
    i32 r4;
    u8 *endp;
    int off0;
    func_080D314C(&sp0, obj + (*(i32 *)obj * 2 + 2), 2);
    r1p = obj + 4;
    off0 = *(i32 *)obj;
    off0 = off0 * 2;
    off0 = off0 + 4;
    endp = obj + off0;
    r5 = endp - 2;
    r6 = (u16 *)endp;
    r4 = (i32)(r5 - r1p) >> 1;
    if (r4 > 0) {
        do {
            r6 = (u16 *)((u8 *)r6 - 2);
            r5 = r5 - 2;
            func_080D314C(r6, r5, 2);
            r4 = r4 - 1;
        } while (r4 > 0);
    }
    func_080D314C(obj + 4, arg2, 2);
    func_080D314C(arg0, &sp0, 2);
    return arg0;
}
