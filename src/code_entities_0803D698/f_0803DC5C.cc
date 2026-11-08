#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC bool func_0803D2B8(u32 a, u32 b);
EC u32 func_0809FEC8(void * p);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809DEE4(void * p);
EC u32 func_0809FC30(void * p, u32 n);
EC u32 func_0809DED0(void);

EC u32 func_0803DC5C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 *s;
    u8 a, b, c;
    u8 d;
    u32 v;
    bool flag;

    s = (u8 *)self;

    if ((s[8650] & 12) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, s + 16);
    a = p[1];
    b = p[2];
    c = p[3];
    v = func_0809FEC8(s + 7380);

    if (v == 19)
    {
        if (a == 2)
        {
            if (b == 9)
                return 21;
            if (b == 13)
                return 22;
        }
        if ((((u32)s[8556] << 27) >> 30) == 1)
            return 23;

        d = s[8520];
        flag = func_0809FDBC(s + 7380) != 0;

        if (func_0803D2B8(a, b) ||
            *(u32 *)(s + 8) == 3 ||
            *(u32 *)(s + 8) == 4)
        {
            if (flag)
            {
                if (d)
                    return 18;
                return 17;
            }
            if (d)
                return 20;
            return 19;
        }
        if (d != 0 && (c == 0 || c == 2))
        {
            if (flag)
                return 13;
            return 16;
        }
        if (flag)
        {
            if (d)
                return 12;
            return 11;
        }
        if (d)
            return 15;
        return 14;
    }

    if (func_0809DEE4(s + 7864) > 4)
    {
        if (func_0803D2B8(a, b))
            return 10;
        if (c == 0)
            return 7;
        return 6;
    }

    u32 w = func_0809FC30(s + 7380, 19);
    if (a == 3 && b == 14 && v == 0 && w != 0)
    {
        if (func_0809DED0() > 9999 &&
            ((((u32)s[8612] << 25) >> 30) != 2))
            return 9;
    }
    if (func_0803D2B8(a, b))
        return 8;
    if (c == 0)
        return 3;
    if (c == 2)
    {
        if (*(u32 *)(s + 8) == 0)
            return 4;
        return 5;
    }
    if (*(u32 *)(s + 8) == 0)
        return 1;
    return 2;
}
