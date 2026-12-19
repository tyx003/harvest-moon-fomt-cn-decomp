#include "prelude.h"
#undef EC

i32 __umodsi3(i32, i32);

typedef struct {
    u32 pad[0x0D];
    i32 cur;
    i32 idx;
    struct { u32 w[8]; } ents[16];
} ObjD0C78;

void func_080D04B0(void);

i32 func_080D0558(u32 arg0) {
    u32 v = arg0;
    i32 hi, lo;

    if (v > 0xFFFF)
        return -1;
    lo = v & 0xFF;
    hi = ((i32)(v & 0xFF00)) >> 8;
    if ((u32)(lo - 0x40) > 0xBC)
        return -1;
    if ((u32)hi <= 0x80)
        return -1;
    if ((u32)hi > 0xEA)
        return -1;
    if ((u32)(hi - 0xA0) <= 0x3F)
        return -1;
    if ((u32)hi <= 0x9F)
        hi -= 0x81;
    else
        hi -= 0xC1;
    lo -= 0x40;
    return hi * 189 + lo;
}
