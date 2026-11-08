#include "prelude.h"

// 0x08036278 (28 字节)
// 同上模板；arg > 1 时调用本类 180 字节的 func_080361C4。

EC void func_08034C94(void * self, int arg);
EC void func_080361C4(void * self);

EC void func_08036278(void * self, int arg)
{
    func_08034C94(self, arg);

    if (arg > 1)
        func_080361C4(self);
}