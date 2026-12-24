/* HMcn semantic names: generated ABI aliases */
#define EntryName_UpdateConfirmDialog func_08006EE0
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
// 0x08006EE0 —— 登记确认对话框步进（cn_fill_011 第 45 函数），中文版
// 来源：美版 src/sub_08006EEC.c（美版 0x08006EEC，416B 同长）
// 映射：GetDialogWindowState->func_08050AC0, UpdateDialogWindow->func_08050AC8,
//   sub_08050D70->func_08050AE8, sub_08050D88->func_08050B00,
//   sub_08050E04->func_08050B7C, sub_08050E44->func_08050BBC,
//   sub_080D3B74->func_080D32E0,
//   D_080E8C78/C90/C94->gUnk_080E80C8/80DC/80E4，
//   偏移 -0xC0：0x463C->0x457C, 0x45F8->0x4538, 0x4638->0x4578,
//   0x4639->0x4579, 0x4636->0x4576, 0x461C->0x455C, 0x4629->0x4569, 0x45F0->0x4530
#include "prelude.h"
#undef EC
#define EC

extern u8 gUnk_080E80C8[], gUnk_080E80DC[], gUnk_080E80E4[];
EC i32 func_08050AC0(void *);
EC i32 func_08050AC8(void *, i32, i32, i32, i32, i32, void *);
EC i32 SceneContext_GetInput(void *);
EC void * SceneContext_GetResourceQueue(void *);
EC void * SceneContext_GetDisplayRegs(void *);
EC i32 SceneContext_GetTaskQueue(void *);
EC i32 SceneContext_GetEvents(void *);
EC void func_08050AE8(void *);
EC void func_08050B00(void *);
EC i32 func_08050B7C(void *);
EC void func_08050BBC(void *, void *, void *, void *, i32, i32, i32);
EC void func_080D32E0(void *, void *);

EC void EntryName_UpdateConfirmDialog(u8 *p)
{
    i32 prevState, input, queue, regs, tasks, events, choice;
    void *dialog;
    void *resultOut;
    if (!*(i32 *)(p + 0x457C))
        return;
    prevState = func_08050AC0(*(void **)(p + 0x4538));
    dialog = *(void **)(p + 0x4538);
    input = SceneContext_GetInput(p);
    queue = (i32)SceneContext_GetResourceQueue(p);
    regs = (i32)SceneContext_GetDisplayRegs(p);
    tasks = (i32)SceneContext_GetTaskQueue(p);
    events = SceneContext_GetEvents(p);
    resultOut = p + 0x4530;
    switch (func_08050AC8(dialog, input, queue, regs, tasks, events, resultOut)) {
    case 0:
        if (p[0x4578]) {
            *(i32 *)(p + 0x457C) = 0;
            p[0x4578] = 0;
        }
        if (p[0x4579]) {
            p[0x4579] = 0;
            p[0x4576] = 1;
            func_080D32E0(p + 0x455C, p + 0x4569);
        }
        func_08050AE8(*(void **)(p + 0x4538));
        break;
    case 3:
        switch (prevState) {
        default:
            func_08050B00(*(void **)(p + 0x4538));
            break;
        case 1:
            if (*(i32 *)(p + 0x457C) == 1)
                func_08050BBC(*(void **)(p + 0x4538), gUnk_080E80C8, gUnk_080E80DC, gUnk_080E80E4, 0, 0, 0);
            break;
        case 4:
        case 5:
            break;
        case 6:
            choice = func_08050B7C(*(void **)(p + 0x4538));
            switch (choice) {
            case 1:
                p[0x4579] = choice;
                break;
            case 2:
                p[0x4578] = 1;
                break;
            }
            break;
        }
        break;
    case 1:
    case 2:
    case 4:
    case 5:
    case 6:
        break;
    }
}
