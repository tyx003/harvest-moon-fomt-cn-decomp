#include "prelude.h"
#undef EC

void func_080B9C38(void *arg0) {
    u32 t;
    t = *((u8 *)arg0 + 0x1C);
    if (t <= 1) goto store_orig;
    if (t == 2) goto store_orig;
    if (t == 9) {
        *((u16 *)((u8 *)arg0 + 0x2A)) = *((u16 *)((u8 *)arg0 + 0x20)) - 0x350;
        return;
    }
    if (t == 0x13) {
        *((u16 *)((u8 *)arg0 + 0x2A)) = *((u16 *)((u8 *)arg0 + 0x20)) - 0x600;
        return;
    }
    if (t == 0x1D) {
        *((u16 *)((u8 *)arg0 + 0x2A)) = *((u16 *)((u8 *)arg0 + 0x20)) - 0x800;
        return;
    }
    if (t == 0x27) {
        *((u16 *)((u8 *)arg0 + 0x2A)) = *((u16 *)((u8 *)arg0 + 0x20)) - 0x600;
        return;
    }
    if (t == 0x31) {
        *((u16 *)((u8 *)arg0 + 0x2A)) = *((u16 *)((u8 *)arg0 + 0x20)) - 0x350;
        return;
    }
    if (t == 0x39) goto store_orig;
    if (t <= 0x39) return;
store_orig:
    *((u16 *)((u8 *)arg0 + 0x2A)) = *((u16 *)((u8 *)arg0 + 0x20));
    return;
}
