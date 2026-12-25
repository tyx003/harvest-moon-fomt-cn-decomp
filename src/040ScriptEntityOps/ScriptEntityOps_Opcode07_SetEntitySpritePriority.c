/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode07_SetEntitySpritePriority func_08012024
#include "prelude.h"

void ScriptEntityOps_Opcode07_SetEntitySpritePriority(void *arg0, i32 arg1, i32 arg2) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    if (r) {
        *(u8 *)((u8 *)r + 0x21) = (u8)arg2;
    }
}
