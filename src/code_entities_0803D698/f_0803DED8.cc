#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC bool func_0803D2B8(u32 a, u32 b);
EC u32 func_0809FEC8(void * p);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809DEE4(void * p);
EC u32 func_0809FC30(void * p, u32 n);
EC u32 func_0809DED0(void);

EC u32 func_0803DED8(void *self)
{
    u8 tmp[4];
    u8 *p;
    u8 *s;
    u8 a, b;
    u8 d;
    u32 v;
    u32 k, lo, hi;
    bool flag;

    s = (u8 *)self;

    /* s[8650] bit 6 */
    if ((((u32)s[8650] << 25) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, s + 16);
    a = p[1];
    b = p[2];
    v = func_0809FEC8(s + 7380);

    if (a == 2 && b == 5 && v != 25)
        return 5;

    if (v == 25)
    {
        if (a == 2)
        {
            if (b == 9)
                return 16;
            if (b == 13)
                return 17;
        }

        /* 2-bit field spanning s[8555] (bit 7) and s[8556] (bit 0).
         * The index must be a variable that is advanced between the two
         * loads: agbcc then emits "adds r1,#1 ; adds r0,r5,r1" instead of
         * reusing the address with an immediate offset.  Loading the second
         * byte through a block-scoped u8 makes the allocator keep the byte
         * index in r1 and put both loaded values in r0/r2 as ROM does. */
        k = 8555;
        lo = s[k];
        lo >>= 7;
        k++;

        u8 hi8 = s[k];
        hi = (hi8 & 1) << 1;

        if ((hi | lo) == 1)
            return 18;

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
        if (flag)
        {
            if (d)
                return 9;
            return 8;
        }
        if (d)
            return 11;
        return 10;
    }

    if (func_0809DEE4(s + 7992) > 4)
    {
        if (func_0803D2B8(a, b))
            return 6;
        if (*(u32 *)(s + 8) == 0)
            return 3;
        return 4;
    }

    u32 w = func_0809FC30(s + 7380, 25);

    if (a == 3 && b == 14 && v == 0 && w != 0)
    {
        if (func_0809DED0() > 9999)
        {
            /* same 2-bit field at s[8611]/s[8612] */
            k = 8611;
            lo = s[k];
            lo >>= 7;
            k++;

            u8 hi8b = s[k];
            hi = (hi8b & 1) << 1;

            if ((hi | lo) != 2)
                return 7;
        }
    }

    if (func_0803D2B8(a, b))
        return 6;
    if (*(u32 *)(s + 8) == 0)
        return 1;
    return 2;
}
