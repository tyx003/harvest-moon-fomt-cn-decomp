/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode12_HideEntityEmote func_08012170
#include "prelude.h"

extern void func_0803215C(void);

void ScriptEntityOps_Opcode12_HideEntityEmote(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    i32 r = ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, arg1);
    if (r) func_0803215C();
}
