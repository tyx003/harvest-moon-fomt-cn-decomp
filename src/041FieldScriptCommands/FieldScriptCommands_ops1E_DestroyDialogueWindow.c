/* HMcn semantic names: generated ABI aliases */
#define FieldScriptCommands_ops1E_DestroyDialogueWindow func_080124BC
#include "prelude.h"

void _call_via_r2(void *, i32, void *);
i32 D_08050A98(i32, i32);

static inline void destroy3960(void *q)
{
    if (q)
        _call_via_r2(q, 3, *(void **)(*(void **)((u8 *)q + 4) + 8));
}

static inline void destroy50D20(void *q)
{
    if (q)
        D_08050A98((i32)q, 3);
}

void FieldScriptCommands_ops1E_DestroyDialogueWindow(u8 *p)
{
    u8 *obj = *(u8 **)(p + 4);
    {
        void **slot = (void **)(obj + 0xB4);
        void *zero = 0;
        if (zero != *slot)
            destroy3960(*slot);
        *slot = zero;
    }
    {
        void **slot = (void **)(obj + 0xB8);
        void *zero = 0;
        if (zero != *slot)
            destroy3960(*slot);
        *slot = zero;
    }
    {
        void **slot = (void **)(obj + 0xAC);
        void *zero = 0;
        if (zero != *slot)
            destroy50D20(*slot);
        *slot = zero;
    }
    *(u16 *)(obj + 0x10) &= 0xFEFF;
}
