#include "prelude.h"

// code_entities_0803D698 区段（0x0803D698-0x0803EB08）：
// 32 个角色状态函数（每个 NPC 一个，返回状态编号 0-4；描述符表 0x080Fxxxx
// 的 +0 项指向它们）+ 2 个共享助手（func_0803D1A0 / func_0803D2B8 在
// cn_fill_041 blob 中，此处仅声明）。
// 编译单元内函数按 ROM 地址顺序排列：state_a(3) -> BB -> state_b(28)。

struct Actor
{
    u8 pad0[16];
    u8 lo : 3;
    u8 hi : 5;
};

EC void func_0803D1A0(void * out, void * src);
EC u8 func_0803D2B8(u32 a, u32 b);
EC u32 func_0809FEC8(void * p);
EC u32 func_0809FDBC(void * p);
EC u32 func_0809DEE4(void * p);
EC u32 func_0809FC30(void * p, u32 n);
EC u32 func_0809DED0(void);
EC u32 func_0809E510(void);
EC u32 func_0809E710(void * p);
EC u8 func_0809E718(void * p);
EC u32 func_0809E5A0(void * p);
EC bool func_0809E5A8(void * p);
EC bool func_0809E5C4(void * p);
EC u32 func_0800BEF4(void * p);

// 0x0803D698 —— 里克（Rick，actor 2）的状态判定函数
EC u32 StateFn_Rick(void * self) asm("func_0803D698");
EC u32 StateFn_Rick(void * self)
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

// 0x0803D8D8 —— 莉莉娅（Lillia，actor 1）的状态判定函数
EC u32 StateFn_Lillia(void * self) asm("func_0803D8D8");
EC u32 StateFn_Lillia(void * self)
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

// 角色状态判定 BB（0x0803D928，308 B）——32 个角色状态函数中最后匹配的一个。
// 返回值 = 状态编号；描述符表（0x080Fxxxx）+0 指向本函数。
//
// 形状约束（勿"简化"，会破坏逐字节匹配）：
//  * 各 case 的 return 2 / return 1 用 goto ret2 / goto ret1 显式共享，
//    ret2 标签必须留在 case 12 内部（ROM 的共享 ret2 块紧跟 case12，
//    case12 落入它），ret1 标签放在 switch 之后（ROM 布局位于 case25
//    与 return 4 之间）；
//  * case 21 必须写成 if (c != 3) goto ret1; 的 bne 形式；
//  * case 3 必须写成 if (c == 0) goto ret2; goto ret1;——若写成 c != 0
//    形式，agbcc 会把与 case19 相同的尾序列 crossjump 合并（省 4 字节），
//    而 ROM 编译器保留两份；c == 0 形状避开合并，但第二个测试的分支
//    极性与 ROM 相反，由 analysis/fix_state_bb_tail.py 机械翻转（Makefile
//    单列规则，同 fix_end_pool.py 机制，不改编译器）。
// 0x0803D928 —— BB 的状态判定函数（308 B，最后完成的一个）
EC u32 StateFn_BB(void * self) asm("func_0803D928");
EC u32 StateFn_BB(void * self)
{
    void *p = (char *)self + 7380;
    u8 tmp[4];
    u8 *q;
    u8 a, b, c;
    u32 n, v;
    u8 r2;

    if (func_0809FDBC(p) != 0)
    {
        if (func_0809E510() <= 59)
        {
            n = func_0809FEC8(p);

            if (n == 31)
                return 3;

            q = tmp;
            func_0803D1A0(q, (char *)self + 16);
            a = q[1];
            b = q[2];
            c = q[3];

            if (a == 2 && b == 13)
                return 5;

            if (func_0803D2B8(a, b))
                return 2;

            v = *(u32 *)((char *)self + 8);

            if (v == 3)
                return 2;

            if (v == 4)
                return 2;

            r2 = *(u8 *)((char *)self + 8520);

            switch (n)
            {
            case 12:
                if (c != 1)
                    goto ret1;
            ret2:
                return 2;

            case 3:
                if (r2 == 0)
                    goto ret2;
                if (c == 0)
                    goto ret2;
                goto ret1;

            case 19:
                if (r2 == 0)
                    goto ret2;
                if (c == 2)
                    goto ret2;
                if (c != 0)
                    goto ret1;
                goto ret2;

            case 21:
                if (c != 3)
                    goto ret1;
                goto ret2;

            case 25:
                if (r2 == 0)
                    goto ret2;
                goto ret1;

            case 31:
            default:
                goto ret1;
            }
        ret1:
            return 1;
        }

        return 4;
    }

    return 0;
}

// 0x0803DA5C —— 克里夫（Cliff）的状态判定函数，226 B（本批最长）
EC u32 StateFn_Cliff(void * self) asm("func_0803DA5C");
EC u32 StateFn_Cliff(void * self)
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

// 0x0803DB40 —— 扎克（Zach，actor 28）的状态判定函数
EC u32 StateFn_Zach(void * self) asm("func_0803DB40");
EC u32 StateFn_Zach(void * self)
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

// 0x0803DB6C —— 多特（Dot，actor 20）的状态判定函数
EC u32 StateFn_Dot(void * self) asm("func_0803DB6C");
EC u32 StateFn_Dot(void * self)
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

// 0x0803DBC4 —— 艾莲（Elli，actor 15）的状态判定函数
EC u32 StateFn_Elli(void * self) asm("func_0803DBC4");
EC u32 StateFn_Elli(void * self)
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

// 0x0803DC08 —— 杰夫（Jeff，actor 17）的状态判定函数
EC u32 StateFn_Jeff(void * self) asm("func_0803DC08");
EC u32 StateFn_Jeff(void * self)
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

// 0x0803DE18 —— 沙夏（Sasha，actor 18）的状态判定函数
EC u32 StateFn_Sasha(void * self) asm("func_0803DE18");
EC u32 StateFn_Sasha(void * self)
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

// 0x0803DE70 —— 达特（Dart）的状态判定函数
EC u32 StateFn_Dart(void * self) asm("func_0803DE70");
EC u32 StateFn_Dart(void * self)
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

// 0x0803E080 —— 露（Luu，联动角色）的状态判定函数
EC u32 StateFn_Luu(void * self) asm("func_0803E080");
EC u32 StateFn_Luu(void * self)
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

// 0x0803E0BC —— 巴基尔（Basil，actor 10）的状态判定函数
EC u32 StateFn_Basil(void * self) asm("func_0803E0BC");
EC u32 StateFn_Basil(void * self)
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

// 0x0803E294 —— 安娜（Anna）的状态判定函数
EC u32 StateFn_Anna(void * self) asm("func_0803E294");
EC u32 StateFn_Anna(void * self)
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

// 0x0803E2F8 —— 霍安（Joan）的状态判定函数
EC u32 StateFn_Joan(void * self) asm("func_0803E2F8");
EC u32 StateFn_Joan(void * self)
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

// 0x0803E55C —— 优（Yu）的状态判定函数
EC u32 StateFn_Yu(void * self) asm("func_0803E55C");
EC u32 StateFn_Yu(void * self)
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

// 0x0803E5E4 —— 笛克（Dick）的状态判定函数
EC u32 StateFn_Dick(void * self) asm("func_0803E5E4");
EC u32 StateFn_Dick(void * self)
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

// 0x0803E658 —— 玛娜（Manna）的状态判定函数
EC u32 StateFn_Manna(void * self) asm("func_0803E658");
EC u32 StateFn_Manna(void * self)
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

// 0x0803E6D0 —— 班（Ban，联动角色）的状态判定函数
EC u32 StateFn_Ban(void * self) asm("func_0803E6D0");
EC u32 StateFn_Ban(void * self)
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

// 0x0803E70C —— 哈里斯（Harris，actor 14）的状态判定函数
EC u32 StateFn_Harris(void * self) asm("func_0803E70C");
EC u32 StateFn_Harris(void * self)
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

// 0x0803E750 —— 卡特（Kate）的状态判定函数
EC u32 StateFn_Kate(void * self) asm("func_0803E750");
EC u32 StateFn_Kate(void * self)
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

// 0x0803E7B4 —— 凯伊（Kai）的状态判定函数
EC u32 StateFn_Kai(void * self) asm("func_0803E7B4");
EC u32 StateFn_Kai(void * self)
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

// 0x0803E8B8 —— 塞巴拉（Sebala）的状态判定函数
EC u32 StateFn_Sebala(void * self) asm("func_0803E8B8");
EC u32 StateFn_Sebala(void * self)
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

// 0x0803E934 —— 格雷（Gray）的状态判定函数
EC u32 StateFn_Gray(void * self) asm("func_0803E934");
EC u32 StateFn_Gray(void * self)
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

// 0x0803EAC4 —— 穆奇（Mugi，actor 4）的状态判定函数
EC u32 StateFn_Mugi(void * self) asm("func_0803EAC4");
EC u32 StateFn_Mugi(void * self)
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
