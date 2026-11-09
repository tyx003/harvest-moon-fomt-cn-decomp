#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);
EC u32 func_0809FEC8(void * p);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809DEE4(void * p);
EC u32 func_0809FC30(void * p, u32 n);
EC u32 func_0809DED0(void);


EC u32 func_0803D698(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((*(u8 *)((char *)self + 8650) & 12) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 4;

    if (*(u32 *)((char *)self + 8) == 0)
    {
        if (c == 2)
            return 3;
        return 1;
    }

    return 2;
}

EC u32 func_0803D6F0(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 *s;
    u8 a, b, c;
    u8 d;
    u32 v;
    bool flag;

    s = (u8 *)self;

    if ((((u32)s[8650] << 28) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, s + 16);
    a = p[1];
    b = p[2];
    c = p[3];
    v = func_0809FEC8(s + 7380);

    if (v == 3)
    {
        if (a == 2 && b == 13)
            return 22;
        if ((((u32)s[8555] << 25) >> 30) == 1)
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
                    return 13;
                return 12;
            }
            if (d)
                return 15;
            return 14;
        }
        if (d != 0 && c == 0)
        {
            if (flag)
                return 8;
            return 11;
        }
        if (flag)
        {
            if (d)
                return 7;
            return 6;
        }
        if (d)
            return 10;
        return 9;
    }

    if (func_0809DEE4(s + 7532) > 4)
    {
        if (a != 1)
            return 0;
        if (func_0803D2B8(1, b))
            return 19;
        if (*(u32 *)(s + 8) == 0)
            return 20;
        return 21;
    }

    if (a == 2 && b == 30 && ((((u32)s[8611] << 30) >> 30) != 2))
        return 17;

    u32 w = func_0809FC30(s + 7380, 3);
    if (a == 3 && b == 14 && v == 0 && w != 0)
    {
        if (func_0809DED0() > 9999 &&
            ((((u32)s[8611] << 26) >> 30) != 2))
            return 18;
    }
    if (func_0803D2B8(a, b))
        return 16;
    if ((((u32)s[8538] << 28) >> 31))
        return 0;
    if (c == 0)
    {
        if (*(u32 *)(s + 8) == 0)
        {
            if (a == 1)
                return 5;
            return 3;
        }
        return 4;
    }
    if (*(u32 *)(s + 8) == 0)
        return 1;
    return 2;
}

EC u32 func_0803D8D8(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((*(u8 *)((char *)self + 8650) & 12) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 3;

    if (c == 0)
        return 2;

    return 1;
}
