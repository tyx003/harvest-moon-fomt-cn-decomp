#include "prelude.h"

// 0x08036414 (28 字节)
// 同上模板；arg > 1 时调用本类 180 字节的 func_08036360。

EC void func_08034C94(void * self, int arg);
EC void func_08036360(void * self);

EC void func_08036414(void * self, int arg)
{
    func_08034C94(self, arg);

    if (arg > 1)
        func_08036360(self);
}