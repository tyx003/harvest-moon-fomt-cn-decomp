/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_opsCA_RunNpcInteractionHook2 func_08016988
#include "prelude.h"

void NpcInteractionCommands_opsCA_RunNpcInteractionHook2(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *))*(void **)((u8 *)v + 256))(q);
}
