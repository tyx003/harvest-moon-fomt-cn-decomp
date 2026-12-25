/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops6C_GetNpcStateValue0 func_080156E4
#include "prelude.h"

i32 NpcWorldScriptCommands_ops6C_GetNpcStateValue0(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 0xA8);
    void *v = *(void **)q;
    void *r = (void *)(((i32 (*)(void *, i32))*(void **)((u8 *)v + 0x40))(q, 0));
    void *vt = *(void **)((u8 *)r + 0x14);
    void *fn = *(void **)((u8 *)vt + 0x84);
    return ((i32 (*)(void *))fn)(r);
}
