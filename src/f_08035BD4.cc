#include "prelude.h"

// CN 0x08035BD4（60 字节）
//
// ANpcEntity 派生类构造：4 个栈实参 (gfx, 0x989, 0x989 + 4, 0x402) 交给基类构造
// 0x08034A80（= __10ANpcEntityP10GameObjectP3NpcUiPCvUiUiUi），
// 再把本类虚表 0x080E6458 写进 +0x14，返回 self。

EC void func_08034A80(void * self, void * game_object, void * npc, u32 kind,
                      const void * gfx, u32 a, u32 b, u32 c);
extern void * vtable_080E6458[];
extern u8 d_080F6AF0[];

EC void * func_08035BD4(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, d_080F6AF0, 0x989, 0x989 + 4, 0x402);

    *(void **)((char *)self + 20) = vtable_080E6458;

    return self;
}