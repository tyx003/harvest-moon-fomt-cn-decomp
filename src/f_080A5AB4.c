#include "prelude.h"
#undef EC

void func_080A5610(void *, void *, i32, i32);
extern u8 D_081067BC[];
extern u8 D_08106F18[][2], D_08106F38[][2], D_08106F48[][2];
extern u8 D_08106F68[];
void func_080A5AB4(void *p, u32 i) {
    switch (*(i32 *)((u8 *)p + 4)) {
    case 0x26:
        if (i > 15) {
            func_080A5610(p, D_081067BC, D_08106F18[i - 16][0], D_08106F18[i - 16][1]);
        } else {
            func_080A5610(p, D_081067BC, D_08106F38[i][0], D_08106F38[i][1]);
        }
        break;
    case 0x27:
        if (i > 15) {
            func_080A5610(p, D_081067BC, D_08106F18[i - 16][0], D_08106F18[i - 16][1]);
        } else {
            func_080A5610(p, D_081067BC, D_08106F48[i][0], D_08106F48[i][1]);
        }
        break;
    case 0x41:
        func_080A5610(p, D_081067BC, D_08106F68[i], 5);
        break;
    }
    *((u8 *)p + 0x29) = 1;
}
