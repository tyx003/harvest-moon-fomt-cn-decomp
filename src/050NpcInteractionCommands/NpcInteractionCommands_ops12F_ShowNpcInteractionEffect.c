/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_ops12F_ShowNpcInteractionEffect func_080169C0
#include "prelude.h"

extern void func_0803854C(i32);

void NpcInteractionCommands_ops12F_ShowNpcInteractionEffect(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    i32 r = ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, 0x5D);
    func_0803854C(r);
}
