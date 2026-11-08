#include "prelude.h"

// 0x08035ECC (28 字节)
// ANpcEntity 子类的虚方法：先交给基类处理，arg > 1 时再刷一次本类状态。

EC void func_08034C94(void * self, int arg);
EC void func_08035E18(void * self);

EC void func_08035ECC(void * self, int arg)
{
    func_08034C94(self, arg);

    if (arg > 1)
        func_08035E18(self);
}