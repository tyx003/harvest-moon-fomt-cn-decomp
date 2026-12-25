/* HMcn semantic names: generated ABI aliases */
#define AdvancedScriptCommands_opsFC_SetEntityMovementMode func_0801418C
#include "prelude.h"

void AdvancedScriptCommands_opsFC_SetEntityMovementMode(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x118))(q, arg1);
}
