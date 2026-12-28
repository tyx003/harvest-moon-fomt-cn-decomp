/* HMcn semantic names: generated ABI aliases */
#define StateScriptCommands_opsB9_BeginEggIncubation func_080145A0
#include "prelude.h"

extern void func_0800C974(void *, i32);

void StateScriptCommands_opsB9_BeginEggIncubation(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    u8 *x = *(u8 **)((u8 *)p + 0x8C);
    void *q;
    void *v;
    func_0800C974(x + 0x410, arg1);
    q = *(void **)((u8 *)p + 0xA8);
    v = *(void **)q;
    ((i32 (*)(void *, i32))*(void **)((u8 *)v + 0xAC))(q, arg1);
}
