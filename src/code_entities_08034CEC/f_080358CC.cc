#include "prelude.h"

// CN 0x080358CC（44 字节）
//
// 造一个 0x8C 字节的从属对象并交给 0x08032250 的 8 实参构造：
//   (new(0x8C), self, 4, 0x1B, 1, 0, 0, false)
// 第 8 个形参必须是 bool —— ROM 里它按字节写栈（strb），写成 u32 会变成整字 str。
// 收尾是 pop {r1}; bx r1（返回构造结果），不是 void 的 pop {r0}; bx r0。

EC void * __builtin_new(u32 size);
EC void * func_08032250(void * obj, void * self, u32 a, u32 b, u32 c, u32 d,
                        u32 e, bool f);

EC void * func_080358CC(void * self)
{
    return func_08032250(__builtin_new(0x8C), self, 4, 0x1B, 1, 0, 0, false);
}