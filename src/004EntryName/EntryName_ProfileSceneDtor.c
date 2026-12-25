/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileSceneDtor func_08004C6C
// 0x08004C6C —— 场景销毁（cn_fill_011 第 18 函数），中文版
// 来源：美版 src/sub_08004C68.c（美版 0x08004C68，20B 同长）
// 新游戏创建场景虚表 0x080E4EC8 的 +0x08 析构槽指向本函数。
// 同一虚表的 +0x0C 指向 0x08004C80 新游戏档案创建流程。
#include "prelude.h"
#undef EC
#define EC

EC void func_080007EC(void *, u32);

EC void EntryName_ProfileSceneDtor(void **p, i32 flags)
{
    *p = (void *)0x080E4EC8;
    func_080007EC(p, flags);
}
