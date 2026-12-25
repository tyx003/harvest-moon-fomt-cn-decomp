/* HMcn semantic names: generated ABI aliases */
#define NpcWorldScriptCommands_opsD2_GetNpcActionValue func_080156B4
#include "prelude.h"

void *_call_via_r2(void **, i32, i32);
i32 D_080338B8(void *);

void *sub_08015964(void *arg0);

void *sub_08015984(void *arg0);

void *sub_080159A4(void *arg0);

i32 NpcWorldScriptCommands_opsD2_GetNpcActionValue(void *arg0, u32 arg1) {
    void **p = *(void **)((i8 *)arg0 + 4);
    if (arg1 - 0x24 <= 6) {
        void **a = *(void ***)((i8 *)p + 0xA8);
        void **b = (void **)_call_via_r2(a, arg1, *(i32 *)((i8 *)*a + 0x40));
        if (b) return D_080338B8(b);
    }
    return 0;
}
