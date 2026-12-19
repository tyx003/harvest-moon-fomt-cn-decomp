#include "prelude.h"

extern void func_080320D0(void *, i32, i32);

void func_0801206C(void *arg0, i32 arg1, i32 arg2, i32 arg3) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    if (r) func_080320D0(r, arg2, arg3);
}
