/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_OpcodeB8_RefreshChickenFeedTrough func_08013FB0
#include "prelude.h"

void ScriptEntityOps_OpcodeB8_RefreshChickenFeedTrough(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0xA0))(q, arg1);
}
