#include "prelude.h"

EC void func_0803569C(void * self, u32 value);
EC void func_080356D4(void * self, u32 value);

// 0x08036848: pick the animation pair by map (7/17/29/37 use the second pair).
EC void func_08036848(void * self)
{
    u32 a = 0x9D3;
    u32 b = 0x9D7;
    u16 map = *(u16 *)((char *)self + 4);

    switch (map)
    {
    case 7:
    case 17:
    case 29:
    case 37:
        a = 0x9DF;
        b = 0x9E3;
        break;
    }

    func_0803569C(self, a);
    func_080356D4(self, b);
}