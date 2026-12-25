/* HMcn semantic names: generated ABI aliases */
#define AdvancedScriptCommands_ops8A_ClearEntityEventScript func_08014164
#include "prelude.h"

void AdvancedScriptCommands_ops8A_ClearEntityEventScript(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    i32 r = ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    if (r) {
        void *vt = *(void **)((u8 *)r + 0x14);
        ((i32 (*)(void *, i32))*(void **)((u8 *)vt + 0x38))((void *)r, 0);
    }
}
