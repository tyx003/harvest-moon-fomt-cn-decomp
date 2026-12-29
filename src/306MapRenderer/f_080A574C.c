#include "prelude.h"
#undef EC

void func_080D30D0(void *, i32, i32, i32);

void func_080A574C(void *obj, i32 mode) {
    u8 *p;
    switch (mode) {
    case 3:
        p = (u8 *)obj + 0x90;
        func_080D30D0(obj, 3, 0, *(i32 *)(*(u8 **)p + 0x24));
        p = (u8 *)obj + 0x90;
        func_080D30D0(obj, 0, 1, *(i32 *)(*(u8 **)p + 0x24));
        break;
    case 0:
        p = (u8 *)obj + 0x90;
        func_080D30D0(obj, 0, 0, *(i32 *)(*(u8 **)p + 0x24));
        p = (u8 *)obj + 0x90;
        func_080D30D0(obj, 1, 1, *(i32 *)(*(u8 **)p + 0x24));
        break;
    case 1:
        p = (u8 *)obj + 0x90;
        func_080D30D0(obj, 1, 0, *(i32 *)(*(u8 **)p + 0x24));
        p = (u8 *)obj + 0x90;
        func_080D30D0(obj, 2, 1, *(i32 *)(*(u8 **)p + 0x24));
        break;
    case 2:
        p = (u8 *)obj + 0x90;
        func_080D30D0(obj, 2, 0, *(i32 *)(*(u8 **)p + 0x24));
        p = (u8 *)obj + 0x90;
        func_080D30D0(obj, 3, 1, *(i32 *)(*(u8 **)p + 0x24));
        break;
    }
    *(u8 *)((u8 *)obj + 0x2A) = 1;
}
