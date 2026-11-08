#include "prelude.h"

EC void func_08034C94(void * self, i32 arg);
EC void func_08036848(void * self);

// 0x08036894: vfunc override; forwards the extra argument, runs the update when > 1.
EC void func_08036894(void * self, i32 arg)
{
    func_08034C94(self, arg);

    if (arg > 1)
        func_08036848(self);
}