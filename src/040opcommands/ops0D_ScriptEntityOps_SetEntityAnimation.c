/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode0D_SetEntityAnimation func_080120BC
#include "prelude.h"

extern void func_08031F44(void *, i32);

void ScriptEntityOps_Opcode0D_SetEntityAnimation(void *arg0, i32 arg1, i32 arg2) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    if (r) {
        if (*(u16 *)((u8 *)r + 0x22) != arg2) {
            func_08031F44(r, arg2);
        }
    }
}
