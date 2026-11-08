#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC bool func_0803D2B8(u32 a, u32 b);
EC u32 func_0809DEE4(void * p);

EC u32 func_0803E810(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;
    u32 v;

    if ((((u32)*(u8 *)((char *)self + 8650) << 27) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];
    v = func_0809DEE4((char *)self + 7720);

    if (v > 4)
    {
        if (func_0803D2B8(a, b))
            return 9;
        if (c == 4)
        {
            if (*(u32 *)((char *)self + 8) == 0)
                return 6;
            return 7;
        }
        return 5;
    }
    if (func_0803D2B8(a, b))
        return 8;
    if (v != 0)
    {
        if (c == 1)
            return 3;
        if (c == 4)
            return 4;
        return 2;
    }
    return 1;
}

