#include "prelude.h"

struct Actor
{
    u8 pad0[16];
    u8 lo : 3;
    u8 hi : 5;
};

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u8 a, u8 b);
EC u32 func_0809FEC8(void * p);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809DEE4(void * p);
EC u32 func_0809FC30(void * p, u32 n);
EC u32 func_0809DED0(void);
EC u32 func_0809E710(void * p);
EC u8 func_0809E718(void * p);
EC u32 func_0809E5A0(void * p);
EC bool func_0809E5A8(void * p);
EC bool func_0809E5C4(void * p);
EC u32 func_0800BEF4(void * p);


EC u32 func_0803DA5C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c, t;

    if ((((u32)*(u8 *)((char *)self + 8650) << 25) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = tmp[0];
    b = p[1];
    c = p[2];
    t = p[3];

    if ((((u32)*(u8 *)((char *)self + 8577) << 26) >> 30) == 2 ||
        ((((u32)*(u8 *)((char *)self + 8565) << 27) >> 31) == 0 &&
         (a > 1 || (a == 1 && b == 3 && c > 28))))
        return 0;

    if ((((u32)*(u8 *)((char *)self + 8577) << 30) >> 30) == 1)
        return 5;

    if (func_0803D2B8(b, c))
        return 4;

    if (a == 1 && b == 2 && c == 15 && (((u32)*(u8 *)((char *)self + 8565) << 27) >> 31) != 0)
        return 2;

    if ((*(u32 *)((char *)self + 8564) & 0x61000) == 0x41000)
    {
        if (t == 6)
            return 3;

        return 2;
    }

    return 1;
}

EC u32 func_0803DB40(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];

    if (func_0803D2B8(a, b))
        return 2;

    return 1;
}

EC u32 func_0803DB6C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 4;

    if (c == 3)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 2;
        return 3;
    }

    return 1;
}

EC u32 func_0803DBC4(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b;

    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];

    if (func_0803D2B8(a, b))
        return 2;

    return 1;
}

EC u32 func_0803DC08(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((((u32)*(u8 *)((char *)self + 8650) << 29) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 4;

    if (c == 2)
        return 2;

    if (c == 0)
        return 3;

    return 1;
}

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

EC u32 func_0803DE18(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((((u32)*(u8 *)((char *)self + 8650) << 29) >> 31))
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

EC u32 func_0803DE70(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c;
    u32 x;

    if ((((u32)*(u8 *)((char *)self + 8650) << 25) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];

    if (func_0803D2B8(b, c))
        return 2;

    x = func_0809FEC8((char *)self + 7380);

    if (b == 2 && c == 5 && x != 25)
        return 3;

    return 1;
}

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

EC u32 func_0803E080(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 t;

    func_0803D1A0(p, (char *)self + 16);
    t = p[3];

    if ((((u32)*(u8 *)((char *)self + 8583) << 27) >> 30) == 2 && t == 0)
        return 1;

    return 0;
}

EC u32 func_0803E0BC(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    if ((((u32)*(u8 *)((char *)self + 8650) << 27) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 4;

    if (c == 1)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 2;
        return 3;
    }

    return 1;
}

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

EC u32 func_0803E294(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, t;

    if ((((u32)*(u8 *)((char *)self + 8650) << 27) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    t = p[3];

    if (func_0803D2B8(a, b))
        return 5;

    if (t == 1)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 3;

        return 4;
    }

    if (*(u32 *)((char *)self + 8) == 0)
        return 1;

    return 2;
}

EC u32 func_0803E2F8(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 a, b;
    u32 lim;
    u32 xv;
    u32 m;

    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];

    if (func_0803D2B8(a, b))
        return 2;

    lim = 200;
    xv = ((struct Actor *)self)->hi * 7 + ((struct Actor *)self)->lo;

    u32 *pa = &lim;
    u32 *pb = &xv;
    m = *(lim > xv ? pb : pa);

    if (m <= 1 && a == 0 && b <= 2)
        return 0;

    return 1;
}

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

EC u32 func_0803E55C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c, t;

    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (b == 2 && c == 30 && (*(u8 *)((char *)self + 8610) >> 6) != 2)
        return 5;

    if (func_0803D2B8(b, c))
        return 4;

    if ((((u32)*(u8 *)((char *)self + 8538) << 28) >> 31) != 0)
        return 0;

    if (t == 1 || t == 3)
        return 3;

    if (*(u32 *)((char *)self + 8) == 0)
        return 1;

    return 2;
}

EC u32 func_0803E5E4(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 b, c, t;

    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (func_0803D2B8(b, c))
        return 5;

    if ((((u32)*(u8 *)((char *)self + 8650) << 25) >> 31) != 0)
        return 0;

    if ((*(u32 *)((char *)self + 8564) & 0x61000) == 0x41000)
    {
        if (t == 6)
            return 4;

        return 3;
    }

    if (t == 6)
        return 2;

    return 1;
}

EC u32 func_0803E658(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 b, c, t;

    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (func_0803D2B8(b, c))
        return 5;

    if ((((u32)*(u8 *)((char *)self + 8650) << 25) >> 31) != 0)
        return 0;

    if (*(u32 *)((char *)self + 8) == 0)
    {
        if (t == 6)
        {
            if ((*(u32 *)((char *)self + 8564) & 0x61000) == 0x41000)
                return 4;

            return 3;
        }

        return 1;
    }

    return 2;
}

EC u32 func_0803E6D0(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 t;

    func_0803D1A0(p, (char *)self + 16);
    t = p[3];

    if ((((u32)*(u8 *)((char *)self + 8582) << 25) >> 30) == 2 && t == 3)
        return 1;

    return 0;
}

EC u32 func_0803E70C(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b;

    if ((((u32)*(u8 *)((char *)self + 8650) << 26) >> 31))
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];

    if (func_0803D2B8(a, b))
        return 2;

    return 1;
}

EC u32 func_0803E750(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c, t;

    if (*(u8 *)((char *)self + 8650) & 0x7C)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (b == 2 && c == 3)
        return 9;

    if (func_0803D2B8(b, c))
        return 8;

    if (t == 1 || t == 3 || *(u32 *)((char *)self + 8) != 0)
        return 1;

    return 2;
}

EC u32 func_0803E7B4(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c, t;

    if ((((u32)*(u8 *)((char *)self + 8650) << 28) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (b == 1)
    {
        if (func_0803D2B8(1, c))
            return 4;

        if (t == 0)
        {
            if (*(u32 *)((char *)self + 8) == 0)
                return 2;

            return 3;
        }

        return 1;
    }

    return 0;
}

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

EC u32 func_0803E8B8(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 b, c, t;
    char *q;

    if ((((u32)*(u8 *)((char *)self + 8650) << 27) >> 31) != 0)
        return 0;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    b = p[1];
    c = p[2];
    t = p[3];

    if (func_0803D2B8(b, c))
        return 4;

    q = (char *)self + 7596;

    if (func_0809E710(q) != 0 && func_0809E718(q) == 0)
        return 5;

    if (t == 4)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 2;

        return 3;
    }

    return 1;
}

EC u32 func_0803E934(void * self)
{
    u8 tmp[4];
    u8 *p = tmp;
    u8 a, b, c;
    u32 st;

    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 5;

    st = *(u32 *)((char *)self + 8);

    if (func_0809E5A0((char *)self + 8036) != 0 &&
        !func_0809E5A8((char *)self + 8036) &&
        !func_0809E5C4((char *)self + 8036) &&
        (u32)(st - 3) > 1)
    {
        switch (func_0809E5A0((char *)self + 8036))
        {
        case 0:
            break;
        case 1:
            switch (func_0800BEF4((char *)self + 500))
            {
            case 0:
                return 6;
            case 1:
                return 7;
            case 2:
                return 13;
            }
            break;
        case 2:
            return 8;
        case 3:
            return 9;
        case 4:
            return 14;
        case 5:
        case 6:
        case 7:
            return 10;
        case 8:
        case 9:
        case 10:
            return 11;
        case 11:
        case 12:
        case 13:
            return 12;
        }
    }

    switch (c)
    {
    default:
        return 1;
    case 4:
    case 5:
        return 2;
    case 6:
        return 3;
    case 0:
        return 4;
    }
}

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

EC u32 func_0803EAC4(void * self)
{
    u8 tmp[4];
    u8 *p;
    u8 a, b, c;

    p = tmp;
    func_0803D1A0(p, (char *)self + 16);
    a = p[1];
    b = p[2];
    c = p[3];

    if (func_0803D2B8(a, b))
        return 4;

    if (c == 1)
    {
        if (*(u32 *)((char *)self + 8) == 0)
            return 2;
        return 3;
    }

    return 1;
}
