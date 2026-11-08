#include "prelude.h"

EC void func_0803D1A0(void * out, void * src);
EC bool func_0803D2B8(u32 a, u32 b);
EC u32 func_0809E5A0(void * p);
EC bool func_0809E5A8(void * p);
EC bool func_0809E5C4(void * p);
EC u32 func_0800BEF4(void * p);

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
