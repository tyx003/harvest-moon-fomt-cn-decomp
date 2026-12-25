/* HMcn semantic names: generated ABI aliases */
#define HeldItemScriptCommands_ops45_UsePlayerHeldItem func_080140C0
#include "prelude.h"

void HeldItemScriptCommands_ops45_UsePlayerHeldItem(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 64))(q, 0);
    void *vt = *(void **)((u8 *)r + 0x14);
    ((void (*)(void *))*(void **)((u8 *)vt + 80))(r);
    *(i32 *)((u8 *)p + 156) = 25;
}
