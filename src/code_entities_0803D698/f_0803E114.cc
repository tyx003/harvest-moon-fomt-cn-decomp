#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC bool func_0803D2B8(u32 a, u32 b);
EC u32 func_0809FEC8(void * p);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809DEE4(void * p);
EC u32 func_0809FC30(void * p, u32 n);
EC u32 func_0809DED0(void);

EC u32 func_0803E114(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 *s;
    u8 a, b, c;
    u32 v;
    bool flag;

    s = (u8 *)self;

    if ((((u32)s[8650] << 27) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, s + 16);
    a = p[1];
    b = p[2];
    c = p[3];
    v = func_0809FEC8(s + 7380);

    if (v == 12)
    {
        if (a == 2)
        {
            if (b == 9)
                return 16;
            if (b == 13)
                return 17;
        }
        if ((((u32)s[8556] << 25) >> 30) == 1)
            return 18;
        flag = func_0809FDBC(s + 7380) != 0;
        if (func_0803D2B8(a, b) ||
            *(u32 *)(s + 8) == 3 ||
            *(u32 *)(s + 8) == 4)
        {
            if (flag)
                return 14;
            return 15;
        }
        if (c == 1)
        {
            if (flag)
                return 11;
            return 13;
        }
        if (flag)
            return 10;
        return 12;
    }

    if (func_0809DEE4(s + 7720) > 4)
    {
        if (func_0803D2B8(a, b))
            return 9;
        if (c == 4)
        {
            if (*(u32 *)(s + 8) == 0)
                return 5;
            return 6;
        }
        return 4;
    }

    u32 w = func_0809FC30(s + 7380, 12);
    if (a == 3 && b == 14 && v == 0 && w != 0)
    {
        if (func_0809DED0() > 9999 &&
            ((((u32)s[8613] << 30) >> 30) != 2))
            return 7;
    }
    if (func_0803D2B8(a, b))
        return 8;
    if (c == 1)
    {
        if (*(u32 *)(s + 8) == 0)
            return 2;
        return 3;
    }
    return 1;
}
