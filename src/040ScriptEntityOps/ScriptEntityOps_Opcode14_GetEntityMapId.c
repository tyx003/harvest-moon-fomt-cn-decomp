/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode14_GetEntityMapId func_08012004
#include "prelude.h"

i32 ScriptEntityOps_Opcode14_GetEntityMapId(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    i32 x = 0x234;
    if (r != 0) {
        x = *(u16 *)((u8 *)r + 4);
    }
    return x;
}
