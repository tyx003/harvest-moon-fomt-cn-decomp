#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC bool func_0803D2B8(u32 a, u32 b);

EC u32 func_0803E360(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 a, b, c;

    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (a == 3 && b == 2 &&
        (*(u32 *)((char *)self + 8568) & 0x43000) == 0x2000)
    {
        if ((((u32)*(u8 *)((char *)self + 8570) << 27) >> 30) != 2)
            return 7;
        return 0;
    }

    if (func_0803D2B8(a, b))
        return 6;

    if (c == 6)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 2;
        return 3;
    }
    if (c == 0)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 4;
        return 5;
    }
    return 1;
}
