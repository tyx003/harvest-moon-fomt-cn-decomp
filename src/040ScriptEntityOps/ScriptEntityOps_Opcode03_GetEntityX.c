/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode03_GetEntityX func_08011F74
#include "prelude.h"

i32 ScriptEntityOps_Opcode03_GetEntityX(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    i32 x = 0;
    if (r) {
        x = *(i32 *)((u8 *)r + 8);
    }
    return x >> 16;
}
