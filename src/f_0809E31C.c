#include "prelude.h"
#undef EC

typedef struct __attribute__((packed)) { u8 kind:4; u8 rest:4; } H4;

i32 func_0809E31C(u8 *a, u8 *b)
{
    u32 k = ((H4 *)a)->kind;
    if (k != ((H4 *)b)->kind) return 0;
    switch (k) {
    case 0:
        return 1;
    case 1:
    case 2: {
        k = 0;
        if ((*(u32 *)a & 0x00FFFF00) == (*(u32 *)b & 0x00FFFF00)) k = 1;
        return k;
    }
    case 3:
    case 4:
    case 6:
    case 7:
    case 8: {
        i32 r = 0;
        if (a[1] == b[1]) r = 1;
        return r;
    }
    default:
        return 0;
    }
}
