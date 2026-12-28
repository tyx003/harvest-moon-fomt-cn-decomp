/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_ops118_SetNpcInteractionParameter func_080165C8
#include "prelude.h"

void D_0800CB5C(u8 *, u32);
void D_0800D7EC(void *, u32);

void NpcInteractionCommands_ops118_SetNpcInteractionParameter(void *arg0, i32 arg1, i32 arg2) {
    u8 ** new_var1;
    void **vt;
    void** new_var4;
    u8* new_var2;
    u8 *r4;
    u8 *obj;
    void** new_var3;
    u8 *base;
    u8* new_var;
    r4 = *(u8 **)((u8 *)arg0 + 4);
    switch (arg1) {
        case 0: {
            new_var1 = (u8 **)(r4 + 0xA8);
            obj = *new_var1;
            vt = *(void ***)obj;
            ((void (*)(u8 *, i32))vt[15])(obj, 0x2C);
            break;
        }
        case 4: {
            register u8 *obj = *(u8 **)(r4 + 0xA8);
            vt = *(void ***)obj;
            ((void (*)(u8 *, i32))vt[15])(obj, 0x2B);
            break;
        }
        case 1:
        case 2: {
            base = *(u8 **)(r4 + 0x8C);
            D_0800D7EC(base + 0x5F0, arg2);
            new_var2 = *(u8 **)(r4 + 0xA8);
            new_var4 = *(void ***)new_var2;
            ((void (*)(u8 *, i32))new_var4[15])(new_var2, arg2 + 0x36);
            break;
        }
        case 3: {
            base = *(u8 **)(r4 + 0x8C);
            D_0800CB5C(base + 0x410, (u32)arg2);
            new_var = *(u8 **)(r4 + 0xA8);
            new_var3 = *(void ***)new_var;
            ((void (*)(u8 *, i32))new_var3[15])(new_var, arg2 + 0x2E);
            break;
        }
    }
}
