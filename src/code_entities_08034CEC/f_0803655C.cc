#include "prelude.h"

// 0x0803655C (48 字节)
// 同上模板（先调本类 func_080364FC）。

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * game_object, u32 a2, u32 a3,
                         u32 a4, u32 a5, u32 a6, bool a7);
EC void func_080364FC(void * self);

EC void * func_0803655C(void * self)
{
    func_080364FC(self);

    return func_08032250((u8 *)__builtin_new(140), self, 5, 0x1B, 1, 0, 0, false);
}