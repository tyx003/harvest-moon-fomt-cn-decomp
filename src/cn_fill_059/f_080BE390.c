#include "prelude.h"
#undef EC

typedef struct { u32 w[7]; } DataBE98;

extern u8 D_081078C4[];

void func_080BE390(void *arg0) {
    DataBE98 sp0;
    i32 b;

    sp0 = *(DataBE98 *)D_081078C4;
    *(u32 *)((i32)arg0 + 0x618) = sp0.w[*(u32 *)((i32)arg0 + 0x614)];
    b = *(u8 *)((i32)arg0 + 0x61C);
    if ((u32)b <= 2) {
        *(u8 *)((i32)arg0 + 0x600) = 2;
    } else if ((u8)(b - 3) <= 2) {
        *(u8 *)((i32)arg0 + 0x600) = 3;
    } else if ((u8)(b - 6) <= 2) {
        *(u8 *)((i32)arg0 + 0x600) = 4;
    } else if ((u8)(b - 9) <= 1) {
        *(u8 *)((i32)arg0 + 0x600) = 5;
    } else if ((u8)(b - 0xB) <= 2) {
        *(u8 *)((i32)arg0 + 0x600) = 7;
    } else if ((u8)(b - 0xE) <= 2) {
        *(u8 *)((i32)arg0 + 0x600) = 9;
    } else if ((u8)(b - 0x11) <= 2) {
        *(u8 *)((i32)arg0 + 0x600) = 0xA;
    } else {
        *(u8 *)((i32)arg0 + 0x600) = 0xB;
    }
}
