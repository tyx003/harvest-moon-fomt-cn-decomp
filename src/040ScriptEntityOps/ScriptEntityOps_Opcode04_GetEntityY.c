/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode04_GetEntityY func_08011F94
#include "prelude.h"

i32 ScriptEntityOps_Opcode04_GetEntityY(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    i32 x = 0;
    if (r) {
        x = *(i32 *)((u8 *)r + 0xC);
    }
    return x >> 16;
}
