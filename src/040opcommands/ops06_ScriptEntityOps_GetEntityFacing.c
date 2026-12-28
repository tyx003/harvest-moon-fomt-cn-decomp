/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode06_GetEntityFacing func_08011FE4
#include "prelude.h"

i32 ScriptEntityOps_Opcode06_GetEntityFacing(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    return r ? *(u8 *)((u8 *)r + 0x20) : 0;
}
