#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC bool func_0803D2B8(u32 a, u32 b);

EC u32 func_0803EA40(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 a, b, c;

    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 5;

    if (a == 2 && b == 30 && (((u32)*(u8 *)((char *)self + 8610) << 26) >> 30) != 2)
        return 6;

    if ((((u32)*(u8 *)((char *)self + 8538) << 28) >> 31))
        return 0;

    if (*(u32 *)((char *)self + 8) == 0)
    {
        if (c == 1)
            return 1;
        if (c == 3)
            return 2;
        return 3;
    }
    return 4;
}

