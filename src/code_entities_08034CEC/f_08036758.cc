#include "prelude.h"

EC void func_08034C94(void * self, i32 arg);
EC void func_08036694(void * self);

// 0x08036758: vfunc override; forwards the extra argument, runs the update when > 1.
EC void func_08036758(void * self, i32 arg)
{
    func_08034C94(self, arg);

    if (arg > 1)
        func_08036694(self);
}