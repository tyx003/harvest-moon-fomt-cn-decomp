#include "prelude.h"
#undef EC

typedef struct { u32 w[7]; } DataBE98;
typedef struct { u8 pad, b, c, d; } Tbl4;

extern u8 D_08107B00[];
extern u8 D_08107ADC[];

void func_080C354C(void *arg0) {
    DataBE98 sp0;
    i32 b;
    i32 t;
    Tbl4 *p;

    sp0 = *(DataBE98 *)D_08107B00;
    *(u32 *)((i32)arg0 + 0x984) = sp0.w[*(u32 *)((i32)arg0 + 0x980)];
    b = *(u8 *)((i32)arg0 + 0x988);
    if ((u32)b <= 2) {
        *(u32 *)((i32)arg0 + 0x8B0) = 0;
    } else if ((u8)(b - 3) <= 2) {
        *(u32 *)((i32)arg0 + 0x8B0) = 1;
    } else if ((u8)(b - 6) <= 2) {
        *(u32 *)((i32)arg0 + 0x8B0) = 2;
    } else if ((u8)(b - 9) <= 1) {
        *(u32 *)((i32)arg0 + 0x8B0) = 3;
    } else if ((u8)(b - 0xB) <= 2) {
        *(u32 *)((i32)arg0 + 0x8B0) = 4;
    } else if ((u8)(b - 0xE) <= 2) {
        *(u32 *)((i32)arg0 + 0x8B0) = 5;
    } else if ((u8)(b - 0x11) <= 2) {
        *(u32 *)((i32)arg0 + 0x8B0) = 6;
    } else {
        *(u32 *)((i32)arg0 + 0x8B0) = 7;
    }
    p = (Tbl4 *)D_08107ADC;
    t = p[*(u32 *)((i32)arg0 + 0x8B0)].b * 3;
    *(u8 *)((i32)arg0 + 0x97C) = t;
}
