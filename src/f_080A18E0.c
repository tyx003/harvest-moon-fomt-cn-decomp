#include "prelude.h"
#undef EC

u32 func_080A18E0(i32 unused, u32 a, i32 b) {
    if (a <= 0x5F) {
        if (b == 1)
            goto sub1A;
        if (b > 1) {
            if (b == 2)
                goto sub3A;
            if (b == 3)
                goto sub5E;
        }
        return a;
sub1A:
        return a - 0x1A;
sub3A:
        return a - 0x3A;
sub5E:
        return a - 0x5E;
    }
    return a - 0x3C;
}
