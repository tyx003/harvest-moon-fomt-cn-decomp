#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D66A4(void *);
i32 func_080D6CA8(u8 *, u32);

i32 func_080D6D20(u8 *p, u32 arg) {
    u8 *slot;
    u32 r;
    i32 ok;
    i32 i;

    if (arg <= 8) {
        for (i = 0, slot = p + 4; i <= 1; ) {
            if (*slot == 0) {
                r = func_080D6CA8(slot, arg);
                ok = 0;
                if (r <= 0xFF) ok = 1;
                if (ok != 0) {
                    p[1] = 0;
                    {
                        u32 v = 0;
                        if (p[4] != 0) v = (0u - (u32)p[0x40]) >> 31;
                        p[0] = (u8)v;
                    }
                    return (i << 8) | (i32)r;
                }
            }
            slot += 0x3C;
            i++;
        }
    } else if (arg == 9 && p[1] != 0) {
        func_080D66A4(p);
        return 0;
    }
    return 0x200;
}
