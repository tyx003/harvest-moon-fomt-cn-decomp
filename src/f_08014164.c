#include "prelude.h"

void func_08014164(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    i32 r = ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    if (r) {
        void *vt = *(void **)((u8 *)r + 0x14);
        ((i32 (*)(void *, i32))*(void **)((u8 *)vt + 0x38))((void *)r, 0);
    }
}
