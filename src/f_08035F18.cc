#include "prelude.h"

// 0x08035F18 (60 字节)
// ANpcEntity 子类构造，4 个常量是 (数据表, 动画, 动画+4, 未知)。
// 基类构造 func_08034A80 就是 ANpcEntity 的构造函数
// （mangled: __10ANpcEntityP10GameObjectP3NpcUiPCvUiUiUi），
// 这里把 (game_object, npc, arg_3) 原样转发，再补 4 个本类常量。
// +20 处写本类虚表。

EC void func_08034A80(void * self, u32 a1, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, u32 a7);

EC void * func_08035F18(void * self, u32 a1, u32 a2, u32 a3)
{
    func_08034A80(self, a1, a2, a3, 0x080F5228, 0x85F, 0x863, 0x3F9);

    *(u32 *)((char *)self + 20) = 0x080E62D8;

    return self;
}