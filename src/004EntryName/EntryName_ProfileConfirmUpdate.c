/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmUpdate func_080056D4
#define SceneContext_GetInput func_080088E4
#define SceneContext_GetDisplayRegs func_08008920
#define SceneContext_GetResourceQueue func_08008928
#define SceneContext_GetTaskQueue func_08008948
#define SceneContext_GetEvents func_08008954
// 0x080056D4 —— 确认对话框步进（窗口版，cn_fill_011 第 26 函数），中文版
// 来源：美版 src/sub_08005814.c（美版 0x08005814，396B 同长）
// 映射（同 06EE0 族）：GetDialogWindowState->func_08050AC0,
//   UpdateDialogWindow->func_08050AC8, sub_08050D70->func_08050AE8,
//   sub_08050D88->func_08050B00, sub_08050E04->func_08050B7C,
//   sub_08050E44->func_08050BBC；
//   D_080E89E4/89F0/89F4->gUnk_080E7E04/7E14/7E1C；
//   偏移 -0x200：0x1A2C->0x182C, 0x1A30->0x1830, 0x1A74/75/76->0x1874/75/76
#include "prelude.h"
#undef EC
#define EC

extern u8 gUnk_080E7E04[], gUnk_080E7E14[], gUnk_080E7E1C[];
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

EC void EntryName_ProfileConfirmUpdate(u8 *scene)
{
    i32 prevState, input, resQueue, displayRegs, taskQueue, events, choice;
    void *window;
    void *result;
    prevState = func_08050AC0(*(void **)(scene + 0x182C));
    window = *(void **)(scene + 0x182C);
    input = SceneContext_GetInput(scene);
    resQueue = (i32)SceneContext_GetResourceQueue(scene);
    displayRegs = (i32)SceneContext_GetDisplayRegs(scene);
    taskQueue = SceneContext_GetTaskQueue(scene);
    events = SceneContext_GetEvents(scene);
    result = scene + 0x1830;
    switch (func_08050AC8(window, input, resQueue, displayRegs, taskQueue, events, result)) {
    case 0:
        if (scene[0x1875])
            scene[0x1874] = 1;
        func_08050AE8(*(void **)(scene + 0x182C));
        break;
    case 3:
        switch (prevState) {
        default:
            func_08050B00(*(void **)(scene + 0x182C));
            break;
        case 1:
            func_08050BBC(*(void **)(scene + 0x182C), gUnk_080E7E04, gUnk_080E7E14, gUnk_080E7E1C, 0, 0, 0);
            break;
        case 4:
        case 5:
            break;
        case 6:
            choice = func_08050B7C(*(void **)(scene + 0x182C));
            switch (choice) {
            case 1:
                scene[0x1875] = 1;
                scene[0x1876] = 1;
                break;
            case 2: {
                u8 no;
                u8 *answered;
                answered = scene + 0x1875;
                no = 0;
                *answered = 1;
                scene[0x1876] = no;
            } break;
            case 0:
            case 3:
            case 4:
            case 5:
            case 6:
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
