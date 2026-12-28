/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_ops11B_GetNpcInteractionData func_08016540
#include "prelude.h"

i32 NpcInteractionCommands_ops11B_GetNpcInteractionData(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = (void *)(((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, 0));
    void *vt = *(void **)((u8 *)r + 0x14);
    void *fn = *(void **)((u8 *)vt + 144);
    return ((i32 (*)(void *))fn)(r);
}
