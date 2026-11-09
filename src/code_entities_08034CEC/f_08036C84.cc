#include "prelude.h"

// 0x08036C84 (28 bytes)
//
// Thin tick wrapper: refresh some shared state, then (only while the counter is
// still > 1) run the per-entity schedule update.

EC void func_08034C94(void * self, i32 a1);
EC void func_08036C04(void * self);

EC void func_08036C84(void * self, i32 a1)
{
    func_08034C94(self, a1);

    if (a1 > 1)
        func_08036C04(self);
}
