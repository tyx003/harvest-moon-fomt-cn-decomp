// 0x08005138 —— 窗口节点释放 A（cn_fill_011 第 21 函数），中文版
// 来源：美版 src/sub_080050DC.c（美版 0x080050DC，48B 同长）
#include "prelude.h"
#undef EC
#define EC

EC void func_080086C4(void *, i32);
EC void func_08050A98(i32, i32);

EC void func_08005138(void *arg0, i32 arg1)
{
    i32 temp_r0;

    *(i32 *)((u8 *)arg0 + 4) = 0x080E4ED8;
    temp_r0 = *(i32 *)((u8 *)arg0 + 0x182C);
    if (temp_r0 != 0) {
        func_08050A98(temp_r0, 3);
    }
    func_080086C4(arg0, arg1);
}
