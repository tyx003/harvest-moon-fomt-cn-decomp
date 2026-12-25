/* HMcn semantic names: generated ABI aliases */
#define EntryName_ProfileSceneCtor func_08004C60
// 0x08004C60 —— vtable 置位（cn_fill_011 第 17 函数），中文版
// 来源：美版 src/sub_08004C5C.c（美版 0x08004C5C，12B 同长）
// 初始化新游戏创建场景：虚表 0x080E4EC8 的 +0x08 指向
// 0x08004C6C（析构），+0x0C 指向 0x08004C80（档案创建流程）。
// 0x080D33A0 分配对象并调用本函数；SceneMain 通过 Run 槽运行场景。
#include "prelude.h"
#undef EC
#define EC

EC void EntryName_ProfileSceneCtor(i32 *arg0)
{
    *arg0 = 0x080E4EC8;
}
