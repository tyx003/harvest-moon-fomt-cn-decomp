/* HMcn semantic names: generated ABI aliases */
#define NpcInteractionCommands_ops11A_GetNpcInteractionState func_08016890
#include "prelude.h"

i32 D_0800D038(void *entry);
i32 D_0800C6B8(void *entry);

i32 NpcInteractionCommands_ops11A_GetNpcInteractionState(void *obj, i32 kind) {
    i32 res;
    u32 base = *(u32 *)((u8 *)obj + 4);

    switch (kind) {
    case 0:
        base = *(u32 *)((u8 *)base + 0x8C);
        if (*(u8 *)(base + 0x219A) & 2)
            goto zero;
        if (*(u8 *)(base + 0x21A1) & 4)
            goto zero;
        res = -1;
        break;
    default:
        res = -1;
        break;
    case 4:
        if ((*(u8 *)(*(u32 *)((u8 *)base + 0x8C) + 0x219C) & 0x10) == 0) res = -1;
        else {
zero:
            res = 0;
        }
        break;
    case 1:
    case 2:
        res = D_0800D038((void *)*(u32 *)((u8 *)base + 0x8C) + 0x5F0);
        break;
    case 3:
        res = D_0800C6B8((void *)*(u32 *)((u8 *)base + 0x8C) + 0x410);
        break;
    }
    return res;
}
