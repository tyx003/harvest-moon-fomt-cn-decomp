/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_opsFB_ShowDialogueTextWithFlag40 func_0801258C
#include "prelude.h"

extern void func_08050B54(void *, i32, i32, i32);

void FieldScriptCommands_opsFB_ShowDialogueTextWithFlag40(void *arg0, i32 arg1) {
    void *p = *(void **)((u8 *)arg0 + 4);
    i32 *o = *(i32 **)((u8 *)p + 0xAC);
    if (o) {
        i32 x = *(i32 *)((u8 *)p + 0xB0);
        func_08050B54(o, arg1, 0x40, x);
        *(i32 *)((u8 *)p + 0x9C) = 17;
    }
}
