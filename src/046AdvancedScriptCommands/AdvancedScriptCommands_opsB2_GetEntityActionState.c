/* HMcn semantic names: generated ABI aliases */
#define AdvancedScriptCommands_opsB2_GetEntityActionState func_08014108
#include "prelude.h"

i32 AdvancedScriptCommands_opsB2_GetEntityActionState(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    return ((i32 (*)(void *))*(void **)((u8 *)v + 0xA4))(q);
}
