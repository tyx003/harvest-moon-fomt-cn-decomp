/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops24_ShowNumberedChoices func_08012730
#include "prelude.h"

void fn_08050BBC(void *, i32, void *, void *, i32, i32, void *);

void FieldScriptCommands_ops24_ShowNumberedChoices(void *self, i32 a1, void *a2, void *a3, i32 a4, i32 a5) {
    u8 *obj = *(u8 **)((u8 *)self + 4);
    void **slot = (void **)(obj + 0xAC);
    void *p = *slot;
    if (p != 0 && a2 != 0 && a3 != 0) {
        if (a4 == 0) {
            void **q = slot + 1;
            void *ex = *q;
            fn_08050BBC(p, a1, a2, a3, a4, a4, ex);
        } else if (a5 == 0) {
            void *ex = *(void **)(obj + 0xB0);
            fn_08050BBC(p, a1, a2, a3, a4, a5, ex);
        } else {
            void *ex = *(void **)(obj + 0xB0);
            fn_08050BBC(p, a1, a2, a3, a4, a5, ex);
        }
        *(u32 *)(obj + 0x9C) = 0x14;
    }
}
