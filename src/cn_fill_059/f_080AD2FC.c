#include "prelude.h"
#undef EC

void func_080AB0C4(void *, i32, i32, i32);

void func_080AD2FC(void *arg0, i32 arg1, i32 arg2, i32 arg3) {
    i32 c2 = 0;
    i32 c3 = 0;
    switch (arg3) {
    case 0: case 1: case 2: case 3:
        c2 = 8; c3 = 16; break;
    case 4:
        c2 = 8; c3 = 11; break;
    case 6: case 7: case 8:
        c2 = 16; c3 = 32; break;
    }
    {
        i32 y;
        func_080AB0C4(*(void **)((u8 *)arg0 + 0x1028), arg1 * 16 + c2, arg2 * 16 + (y = c3 + 56), arg3);
    }
}
