#include "prelude.h"

// CN 0x08035D08（60 字节）
//
// ANpcEntity 派生类构造：4 个栈实参 (gfx, 0x80B, 0x80B + 4, 0x3F5) 交给基类构造
// 0x08034A80（= __10ANpcEntityP10GameObjectP3NpcUiPCvUiUiUi），
// 再把本类虚表 0x080E6398 写进 +0x14，返回 self。

EC void func_08034A80(void * self, void * game_object, void * npc, u32 kind,
                      const void * gfx, u32 a, u32 b, u32 c);
extern void * vtable_080E6398[];
extern u8 d_080F421C[];

EC void * func_08035D08(void * self, void * game_object, void * npc, u32 kind)
{
    func_08034A80(self, game_object, npc, kind, d_080F421C, 0x80B, 0x80B + 4, 0x3F5);

    *(void **)((char *)self + 20) = vtable_080E6398;

    return self;
}