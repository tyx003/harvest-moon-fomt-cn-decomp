/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileConfirmBegin func_080052C4
#define SceneContext_SetDisplayFlagAndWait func_0800872C
// 0x080052C4 / 0x080052D0 —— 转发与状态复位（cn_fill_011 第 23/24 函数），中文版
// 来源：美版 src/sub_08005268.c / sub_08005274.c（同长 12B/24B）
#include "prelude.h"
#undef EC
#define EC

EC void SceneContext_SetDisplayFlagAndWait(void);

EC void EntryName_ProfileConfirmBegin(void)
{
    SceneContext_SetDisplayFlagAndWait();
}
