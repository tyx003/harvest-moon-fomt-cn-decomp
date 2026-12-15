#include "prelude.h"
#undef EC

static inline i32 ScanAD(void *object,u32 limit) {
            u32 slot;
            u8 *p;
            slot = 6;
            p = (u8 *)object + 0x555;
            while (slot < limit) {
                if (*p == 0) {
                    *p = 1;
                    return slot;
                }
                p += 0x84;
                ++slot;
            }
            return 21;
}
i32 func_080AD010(void *object, i32 index) {
    switch (index) {
        case 0: return 0;
        case 1: return 1;
        case 2: return 1;
        case 3: return 2;
        case 4: return 1;
        case 5: return 2;
        case 6: return 5;
        case 7: return 5;
        case 8: return 5;
        case 14: return 3;
        case 15: return 4;
        case 17: return 4;
        case 18: return 4;
        case 16: return 4;
        case 26: return 5;
        case 9: case 10: case 11: case 12: case 13: case 19:
        case 20: case 21: case 22: case 23: case 24: case 25:
        default: {
            return ScanAD(object,22);
        }
    }
}
