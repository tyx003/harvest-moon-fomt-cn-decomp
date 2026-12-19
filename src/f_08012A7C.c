#include "prelude.h"

void func_08012A7C(void *arg0, u16 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    *(u16 *)((u8 *)p + 0xE0) = arg1;
    *(u32 *)((u8 *)p + 0x9C) = 21;
}
