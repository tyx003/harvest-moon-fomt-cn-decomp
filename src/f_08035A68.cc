#include "prelude.h"

// CN 0x08035A68（48 字节）
//
// 先重置一遍（0x08035998），再造 0x8C 字节的从属对象；
// 构造的 kind 实参是 5（区别于 0x080358CC 家族的 4）。

EC void func_08035998(void * self);
EC void * __builtin_new(u32 size);
EC void * func_08032250(void * obj, void * self, u32 a, u32 b, u32 c, u32 d,
                        u32 e, bool f);

EC void * func_08035A68(void * self)
{
    func_08035998(self);

    return func_08032250(__builtin_new(0x8C), self, 5, 0x1B, 1, 0, 0, false);
}