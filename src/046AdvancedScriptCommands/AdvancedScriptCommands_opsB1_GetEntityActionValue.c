/* HMcn semantic names: generated ABI aliases */
#define AdvancedScriptCommands_opsB1_GetEntityActionValue func_08014120
#include "prelude.h"

i32 AdvancedScriptCommands_opsB1_GetEntityActionValue(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    return ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0xA8))(q, arg1);
}
