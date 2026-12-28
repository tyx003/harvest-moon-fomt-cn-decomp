#define NpcInteractionCommands_RequestMap1DUpdate func_080169A4
#include "prelude.h"

void NpcInteractionCommands_RequestMap1DUpdate(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *))*(void **)((u8 *)v + 260))(q);
}
