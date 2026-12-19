#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D6664(void *);
u32 func_080D6B9C(u8 *, u32);

i32 func_080D6C38(u8 *p, u32 arg1) {
    u8 *slot;
    u8 v, ok;
    u32 r;
    int i, temp;

    if (arg1 <= 6) {
        for (i = 0, slot = p + 4; i <= 1; i++) {
            temp = *slot;
            if (temp == 0) {
                r = func_080D6B9C(slot, arg1);
                ok = 0;
                if (r <= 0x3F) ok = 1;
                if (ok != 0) {
                    p[1] = temp;
                    v = 0;
                    if (p[4] != 0) v = ((u32)(0 - p[0x10])) >> 31;
                    p[0] = v;
                    return (i << 6) | r;
                }
            }
            slot += 0xC;
        }
    } else if (arg1 == 7) {
        if (p[1] != 0) {
            func_080D6664(p);
            return 0;
        }
    }
    return 0x80;
}
