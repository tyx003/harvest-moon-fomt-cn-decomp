/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_opsC7_SetNpcInteractionMode func_08016938
#include "prelude.h"

void NpcInteractionCommands_opsC7_SetNpcInteractionMode(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *, i32))*(void **)((u8 *)v + 268))(q, arg1);
}
