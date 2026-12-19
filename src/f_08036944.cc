#include "prelude.h"

EC void func_08034C48(void * self, u32 arg);

// 0x08036944: position trigger, calls vtable slot +0x114 at (244,171) on map 2.
EC void func_08036944(void * self, u32 arg)
{
    i32 x = *(i16 *)((char *)self + 0x0A);
    i32 y = *(i16 *)((char *)self + 0x0E);

    func_08034C48(self, arg);

    if (*(u16 *)((char *)self + 4) != 2)
        return;
    if (x == 244 && y == 171)
        return;

    i32 x2 = *(i16 *)((char *)self + 0x0A);
    i32 y2 = *(i16 *)((char *)self + 0x0E);

    if (x2 == 244 && y2 == 171)
        ((void (*)(void *)) * (void **)((char *)*(void **)*(void **)self + 0x114))(((void **)self)[0]);
}