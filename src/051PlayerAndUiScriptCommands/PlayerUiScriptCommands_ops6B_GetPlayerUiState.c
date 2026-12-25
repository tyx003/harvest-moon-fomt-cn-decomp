/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops6B_GetPlayerUiState func_08016C30
#include "prelude.h"

void PlayerUiScriptCommands_ops6B_GetPlayerUiState(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = ((void *(*)(void *, i32))*(void **)((u8 *)v + 64))(q, 0);
    void *vt = *(void **)((u8 *)r + 0x14);
    ((void (*)(void *))*(void **)((u8 *)vt + 112))(r);
    *(i32 *)((u8 *)p + 156) = 25;
}
