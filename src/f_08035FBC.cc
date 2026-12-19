#include "prelude.h"

// 0x08035FBC (44 字节)
// 同上模板，但第 6 个实参是 2。

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * self, void * game_object, u32 a2, u32 a3,
                         u32 a4, u32 a5, u32 a6, bool a7);

EC void * func_08035FBC(void * self)
{
    return func_08032250((u8 *)__builtin_new(140), self, 4, 0x1B, 1, 2, 0, false);
}