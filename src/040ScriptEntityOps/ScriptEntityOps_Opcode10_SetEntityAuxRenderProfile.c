/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode10_SetEntityAuxRenderProfile func_0801218C
#include "prelude.h"

extern void func_08032174(void *, i32);

void ScriptEntityOps_Opcode10_SetEntityAuxRenderProfile(void *arg0, i32 arg1, i32 arg2) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    if (r) func_08032174(r, arg2);
}
