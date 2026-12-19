#include "prelude.h"

extern void func_08038590(i32);

void func_08016A1C(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    i32 r = ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, 0x5D);
    func_08038590(r);
    *(i32 *)((u8 *)p + 0x9C) = 27;
}
