/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_opsC8_SetNpcInteractionParameter2 func_08016954
#include "prelude.h"

void NpcInteractionCommands_opsC8_SetNpcInteractionParameter2(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *, i32))*(void **)((u8 *)v + 272))(q, arg1);
}
