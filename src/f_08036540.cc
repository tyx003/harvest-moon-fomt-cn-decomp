#include "prelude.h"

// 0x08036540 (28 字节)
// 同上模板；arg > 1 时调用本类 68 字节的 func_080364FC。

EC void func_08034C94(void * self, int arg);
EC void func_080364FC(void * self);

EC void func_08036540(void * self, int arg)
{
    func_08034C94(self, arg);

    if (arg > 1)
        func_080364FC(self);
}