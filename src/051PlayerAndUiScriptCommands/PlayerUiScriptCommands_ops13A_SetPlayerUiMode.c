/* HMcn semantic names: generated ABI aliases */
#define PlayerUiScriptCommands_ops13A_SetPlayerUiMode func_08016C84
#include "prelude.h"

void PlayerUiScriptCommands_ops13A_SetPlayerUiMode(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *, i32))*(void **)((u8 *)v + 356))(q, arg1);
}
