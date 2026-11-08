#include "prelude.h"

// 0x08035EE8 (48 字节)
// 工厂/构造：先刷本类状态，再 new 一个 140 字节的基类子对象交给 func_08032250。

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * game_object, u32 a2, u32 a3,
                         u32 a4, u32 a5, u32 a6, bool a7);
EC void func_08035E18(void * self);

EC void * func_08035EE8(void * self)
{
    func_08035E18(self);

    return func_08032250((u8 *)__builtin_new(140), self, 5, 0x1B, 1, 0, 0, false);
}