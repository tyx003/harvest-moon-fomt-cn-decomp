#include "prelude.h"

// CN 0x08035DDC（60 字节）
//
// ANpcEntity 派生类构造：4 个栈实参 (gfx, 0x813, 0x813 + 4, 0x3F6) 交给基类构造
// 0x08034A80（= __10ANpcEntityP10GameObjectP3NpcUiPCvUiUiUi），
// 再把本类虚表 0x080E6318 写进 +0x14，返回 self。

EC void func_08034A80(void * self, void * game_object, void * npc, u32 kind,
                      const void * gfx, u32 a, u32 b, u32 c);
extern void * vtable_080E6318[];
extern u8 d_080F45D0[];

EC void * func_08035DDC(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, d_080F45D0, 0x813, 0x813 + 4, 0x3F6);

    *(void **)((char *)self + 20) = vtable_080E6318;

    return self;
}