/* HMcn semantic names: generated ABI aliases */
#define HeldItemScriptCommands_ops46_ClearPlayerHeldItem func_080140E8
#include "prelude.h"

void HeldItemScriptCommands_ops46_ClearPlayerHeldItem(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 168);
    void *v = *(void **)q;
    void *ret = ((void *(*)(void *, i32))*(void **)((u8 *)v + 64))(q, 0);
    void *vt = *(void **)((u8 *)ret + 20);
    void *fn = *(void **)((u8 *)vt + 84);
    ((void (*)(void *))fn)(ret);
}
