/* HMcn semantic names: generated ABI aliases */
#define EntryName_GetName func_08007118
#define EntryName_GetDirectName func_08007124
// 0x08007118 —— 名牌登记名称缓冲访问器 ×2（cn_fill_011 第 51/52 函数），中文版
// CN 独有（美版无对应），从 ROM 反汇编手工重建：
//   0x08007118 (12B): return *(void **)(arg0 + 4) + 0x455C;
//   0x08007124 (12B 含 2B 对齐): return (u8 *)arg0 + 0x455C;
//   0x0800712C (4B): 上一函数的字面池（0x455C），随本文件一并生成
#include "prelude.h"
#undef EC
#define EC

EC void *EntryName_GetName(void *arg0)
{
    return (u8 *)*(void **)((u8 *)arg0 + 4) + 0x455C;
}

EC void *EntryName_GetDirectName(void *arg0)
{
    return (u8 *)arg0 + 0x455C;
}
