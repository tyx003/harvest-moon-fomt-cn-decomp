/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_ops130_ShowNpcInteractionEffectAndWait func_080169DC
#include "prelude.h"

extern void func_0803855C(i32);

void NpcInteractionCommands_ops130_ShowNpcInteractionEffectAndWait(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    i32 r = ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, 0x5D);
    func_0803855C(r);
    *(i32 *)((u8 *)p + 0x9C) = 28;
}
