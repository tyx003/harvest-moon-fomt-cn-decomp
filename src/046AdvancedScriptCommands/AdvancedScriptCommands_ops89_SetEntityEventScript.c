/* HMcn semantic names: generated ABI aliases */
#define AdvancedScriptCommands_ops89_SetEntityEventScript func_08014138
#include "prelude.h"

void AdvancedScriptCommands_ops89_SetEntityEventScript(void *arg0, i32 arg1, i32 arg2) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    if (r) {
        void *vt = *(void **)((u8 *)r + 0x14);
        ((i32 (*)(void *, i32))*(void **)((u8 *)vt + 0x38))(r, arg2);
    }
}
