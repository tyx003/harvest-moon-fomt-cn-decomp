/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_ops103_GetInteractingAnimalIndex func_08014C30
#include "prelude.h"

i32 NpcWorldScriptCommands_ops103_GetInteractingAnimalIndex(void *arg0) {
    void *p = *(void **)((u8 *)arg0 + 4);
    void *q = *(void **)((u8 *)p + 168);
    void *v = *(void **)q;
    void *ret = ((void *(*)(void *, i32))*(void **)((u8 *)v + 64))(q, 0);
    void *vt = *(void **)((u8 *)ret + 20);
    void *fn = *(void **)((u8 *)vt + 120);
    return ((i32 (*)(void *))fn)(ret);
}
