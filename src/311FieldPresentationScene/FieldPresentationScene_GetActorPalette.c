#include "prelude.h"
#undef EC

i32 func_080AC3A4(void *base, i32 index);

i32 func_080AD534(void *base, i32 index) {
    u8 *b = (u8 *)base + 0x19C;
    u8 *p = b + index;
    i32 v;
    v = *p - 0x10;
    if (v < 0) {
        v = func_080AC3A4(b, index);
        *p = v + 0x10;
    }
    return v;
}
