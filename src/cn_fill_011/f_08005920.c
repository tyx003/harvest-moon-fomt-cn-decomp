// 0x08005920 —— 窗口标志读取（直取，CN 独有拆分），中文版
// 与美版 sub_08005A50 同源；CN 拆分后的第二函数（12B）
#include "prelude.h"
#undef EC
#define EC

EC u8 func_08005920(void *arg0)
{
    return *(u8 *)((u8 *)arg0 + 0x1876);
}
