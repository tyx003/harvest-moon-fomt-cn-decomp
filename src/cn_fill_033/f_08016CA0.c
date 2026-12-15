#include "prelude.h"

void func_08016CA0(void *arg0, u8 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, 0);
    void *vt = *(void **)((u8 *)r + 0x14);
    ((i32 (*)(void *, i32))*(void **)((u8 *)vt + 0x9C))(r, arg1);
}
