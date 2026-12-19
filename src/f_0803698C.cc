#include "prelude.h"

EC void func_08034C94(void * self, i32 arg);

// 0x0803698C: position trigger, guarded by "update stage > 1".
EC void func_0803698C(void * self, i32 arg)
{
    i32 x = *(i16 *)((char *)self + 0x0A);
    i32 y = *(i16 *)((char *)self + 0x0E);

    func_08034C94(self, arg);

    if (arg <= 1)
        return;
    if (*(u16 *)((char *)self + 4) != 2)
        return;
    if (x == 244 && y == 171)
        return;

    i32 x2 = *(i16 *)((char *)self + 0x0A);
    i32 y2 = *(i16 *)((char *)self + 0x0E);

    if (x2 == 244 && y2 == 171)
        ((void (*)(void *)) * (void **)((char *)*(void **)*(void **)self + 0x114))(((void **)self)[0]);
}