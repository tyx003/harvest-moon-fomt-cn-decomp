/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode17_PanCameraTo func_0801225C
#include "prelude.h"

void ScriptEntityOps_Opcode17_PanCameraTo(void *arg0, i32 arg1, i32 arg2, i32 arg3) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    ((i32 (*)(void *, i32, i32, i32))*(void **)((u8 *)v + 0x24))(q, arg1, arg2, arg3);
}
