#include "prelude.h"

// CN 0x08035890（60 字节）
//
// ANpcEntity 派生类构造：把 4 个资源/参数作为栈实参交给基类构造
// （0x08034A80 = __10ANpcEntityP10GameObjectP3NpcUiPCvUiUiUi），
// 再把本类虚表写进 +0x14，返回 self。
//
// 栈实参是 (const void *gfx, u32, u32, u32)，其中第 3 个恰是第 2 个 +4，
// agbcc 会复用同一个池字面量再 `adds r0,#4`（所以函数只有 60 字节）。

EC void func_08034A80(void * self, void * game_object, void * npc, u32 kind,
                      const void * gfx, u32 a, u32 b, u32 c);
extern void * vtable_080E65D8[];
extern u8 d_080F2068[];

EC void * func_08035890(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, d_080F2068, 0x25F, 0x25F + 4, 0x3E2);

    *(void **)((char *)self + 20) = vtable_080E65D8;

    return self;
}