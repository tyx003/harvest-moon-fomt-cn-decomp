/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops27_ShowChoices func_080127A0
#include "prelude.h"

void D_08050B98(void *, i32, i32, i32, i32, i32, i32, void *);

void FieldScriptCommands_ops27_ShowChoices(void *self, i32 a1, i32 a2, i32 a3, i32 a4, i32 a5, i32 a6) {
    u8 *obj = *(u8 **)((u8 *)self + 4);
    void **slot = (void **)(obj + 0xAC);
    void *p = *slot;
    if (p != 0 && a1 != 0 && a2 != 0) {
        if (a3 == 0) {
            void **q = slot + 1;
            void *ex = *q;
            D_08050B98(p, a1, a2, a3, a3, a3, a3, ex);
        } else if (a4 == 0) {
            void *ex = *(void **)(obj + 0xB0);
            D_08050B98(p, a1, a2, a3, a4, a4, a4, ex);
        } else if (a5 == 0) {
            void *ex = *(void **)(obj + 0xB0);
            D_08050B98(p, a1, a2, a3, a4, a5, a5, ex);
        } else if (a6 == 0) {
            void *ex = *(void **)(obj + 0xB0);
            D_08050B98(p, a1, a2, a3, a4, a5, a6, ex);
        } else {
            void *ex = *(void **)(obj + 0xB0);
            D_08050B98(p, a1, a2, a3, a4, a5, a6, ex);
        }
        *(u32 *)(obj + 0x9C) = 0x14;
    }
}
