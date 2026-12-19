#include "prelude.h"

// 0x08035FEC (56 字节)
// 同上族；第 3、4 个常量相同（agbcc 只物化一次）。
// 基类构造 func_08034A80 就是 ANpcEntity 的构造函数
// （mangled: __10ANpcEntityP10GameObjectP3NpcUiPCvUiUiUi），
// 这里把 (game_object, npc, arg_3) 原样转发，再补 4 个本类常量。
// +20 处写本类虚表。

EC void func_08034A80(void * self, u32 a1, u32 a2, u32 a3,
                        u32 a4, u32 a5, u32 a6, u32 a7);

EC void * func_08035FEC(void * self, u32 a1, u32 a2, u32 a3)
{
    func_08034A80(self, a1, a2, a3, 0x080F2C14, 0x685, 0x685, 0x3EE);

    *(u32 *)((char *)self + 20) = 0x080E6258;

    return self;
}