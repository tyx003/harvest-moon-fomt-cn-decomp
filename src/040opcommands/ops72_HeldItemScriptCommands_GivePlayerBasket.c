/* HMcn semantic names: generated ABI aliases */
#define HeldItemScriptCommands_ops72_GivePlayerBasket func_0801406C
#include "prelude.h"

i32 HeldItemScriptCommands_ops72_GivePlayerBasket(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, 0);
    void *vt = *(void **)((u8 *)r + 0x14);
    ((void (*)(void *))*(void **)((u8 *)vt + 0x60))(r);
    *(i32 *)((u8 *)p + 0x9C) = 25;
    return 1;
}
