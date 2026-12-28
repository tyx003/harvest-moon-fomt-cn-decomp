/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops68_GetPlayerInteractionMap func_08016B30
#include "prelude.h"

extern void *D_0300040C;

struct S8 {
    u32 a;
    u32 b;
};

i32 PlayerUiScriptCommands_ops68_GetPlayerInteractionMap(void) {
    u8 *p = (u8 *)D_0300040C;
    return ((struct S8 *)(p + 0x36C))->b;
}
