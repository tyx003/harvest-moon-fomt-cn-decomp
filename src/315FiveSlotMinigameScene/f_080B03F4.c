#include "prelude.h"
#undef EC

typedef struct { u32 w[7]; } Tbl7;
extern u8 D_081070B0[];

void func_080B03F4(u8 *obj) {
    Tbl7 tbl;
    u32 v;

    tbl = *(Tbl7 *)D_081070B0;
    *(u32 *)(obj + 0x934) = tbl.w[*(u32 *)(obj + 0x930)];
    v = obj[0x938];
    if (v <= 2) {
        obj[0x90E] = 0xA;
    } else if ((u8)(v - 3) <= 2) {
        obj[0x90E] = 0xF;
    } else if ((u8)(v - 6) <= 2) {
        obj[0x90E] = 0x14;
    } else if ((u8)(v - 9) <= 1) {
        obj[0x90E] = 0x1E;
    } else if ((u8)(v - 0xB) <= 2) {
        obj[0x90E] = 0x23;
    } else if ((u8)(v - 0xE) <= 2) {
        obj[0x90E] = 0x2D;
    } else if ((u8)(v - 0x11) <= 2) {
        obj[0x90E] = 0x37;
    } else {
        obj[0x90E] = 0x3C;
    }
}
