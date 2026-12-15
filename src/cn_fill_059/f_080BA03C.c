#include "prelude.h"
#undef EC

i32 func_080088D4();
i32 func_08008B74(i32, i32);

void func_080BA03C(u8 *p) {
    u8 v;
    i16 val;
    if (!(func_080088D4() & 8)) return;
    func_08008B74((i32)(p + 0x714), 0xB8);
    v = *(u8 *)(p + 0xB31);
    if (v != 0) {
        *(u8 *)(p + 0xB31) = 0;
        *(i16 *)(*(void **)(p + 0x7A4) + 0x10) = (val = 0x100);
        *(i16 *)(*(void **)(p + 0x7A8) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x87C) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x880) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x91C) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x920) + 0x10) = val;
    } else {
        val = v;
        *(i16 *)(*(void **)(p + 0x7A4) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x7A8) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x87C) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x880) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x91C) + 0x10) = val;
        *(i16 *)(*(void **)(p + 0x920) + 0x10) = val;
        *(u8 *)(p + 0xB31) = 1;
    }
}
