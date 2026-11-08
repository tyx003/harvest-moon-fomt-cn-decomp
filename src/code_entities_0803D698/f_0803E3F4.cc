#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC bool func_0803D2B8(u32 a, u32 b);
EC u32 func_0809FEC8(void * p);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809DEE4(void * p);
EC u32 func_0809FC30(void * p, u32 n);
EC u32 func_0809DED0(void);

EC u32 func_0803E3F4(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;
    u32 v;
    bool flag;

    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];
    v = func_0809FEC8((char *)self + 7380);

    if (v == 21)
    {
        if (a == 2)
        {
            if (b == 9)
                return 14;
            if (b == 13)
                return 15;
        }
        if ((((u32)*(u8 *)((char *)self + 8556) << 29) >> 30) == 1)
            return 16;
        flag = func_0809FDBC((char *)self + 7380) != 0;
        if (func_0803D2B8(a, b) ||
            *(u32 *)((char *)self + 8) == 3 ||
            *(u32 *)((char *)self + 8) == 4)
        {
            if (flag)
                return 12;
            return 13;
        }
        if (c == 3)
        {
            if (flag)
                return 9;
            return 11;
        }
        if (flag)
            return 8;
        return 10;
    }

    if (func_0809DEE4((char *)self + 7908) > 4)
    {
        if (func_0803D2B8(a, b))
            return 7;
        if (c == 3)
            return 4;
        return 3;
    }

    u32 w = func_0809FC30((char *)self + 7380, 21);
    if (a == 3 && b == 14 && v == 0 && w != 0)
    {
        if (func_0809DED0() > 9999 &&
            ((((u32)*(u8 *)((char *)self + 8612) << 28) >> 30) != 2))
            return 6;
    }
    if (func_0803D2B8(a, b))
        return 5;
    if (c == 3)
        return 2;
    return 1;
}
