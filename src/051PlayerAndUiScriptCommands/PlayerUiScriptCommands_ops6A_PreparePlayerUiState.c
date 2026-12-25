/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops6A_PreparePlayerUiState func_08016C10
#include "prelude.h"

void PlayerUiScriptCommands_ops6A_PreparePlayerUiState(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 168);
    void *v = *(void **)q;
    void *ret = ((void *(*)(void *, i32))*(void **)((u8 *)v + 64))(q, 0);
    void *vt = *(void **)((u8 *)ret + 20);
    void *fn = *(void **)((u8 *)vt + 108);
    ((void (*)(void *))fn)(ret);
}
