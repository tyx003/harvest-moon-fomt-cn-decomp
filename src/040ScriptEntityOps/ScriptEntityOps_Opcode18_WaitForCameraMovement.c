/* HMcn semantic names: generated ABI aliases */
#define ScriptEntityOps_Opcode18_WaitForCameraMovement func_08012274
#include "prelude.h"

void ScriptEntityOps_Opcode18_WaitForCameraMovement(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    i32 r = ((i32 (*)(void *))*(void **)((u8 *)v + 0x28))(q);
    if ((r << 24) == 0) {
        *(i32 *)((u8 *)p + 0x9C) = 23;
    }
}
