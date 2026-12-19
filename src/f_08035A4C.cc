#include "prelude.h"

// CN 0x08035A4C（26 字节 + 2 字节 00 对齐填充 = 28 字节）
//
// 先走一次父类/场景侧的更新（0x08034C94，第二个形参有符号），
// 参数 > 1 时才再走 0x08035998。

EC void func_08034C94(void * self, i32 n);
EC void func_08035998(void * self);

EC void func_08035A4C(void * self, i32 n)
{
    func_08034C94(self, n);

    if (n > 1)
        func_08035998(self);
}