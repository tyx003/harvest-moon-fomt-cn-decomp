/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops5B_ChangePlayerStaminaAndFatigue func_08014AE0
#include "prelude.h"

void NpcWorldScriptCommands_ops5B_ChangePlayerStaminaAndFatigue(void *arg0, i32 arg1, i32 arg2) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, 0);
    void *vt = *(void **)((u8 *)r + 0x14);
    ((i32 (*)(void *, i32, i32))*(void **)((u8 *)vt + 0x64))(r, arg1, arg2);
}
