#include "prelude.h"
#undef EC

u32 func_0800AF3C(u32 *a, u32 *b, u32 *c);
void func_080A56F8(void);
void func_080CF72C(u8 *obj, i32 x, i32 y, u32 *p, u32 value);

void func_080CF430(u8 *arg0)
{
    u8 *base;
    i32 i, j, i2, up, down, ok;
    u32 *p, *q, *pu, *pd;
    u32 res;

    func_080A56F8();
    if (*(u32 *)(arg0 + 4) != 0x3E)
        return;
    for (i = 0; (u32)i <= 6; i++) {
        base = arg0 + 0x94;
        for (j = 0, i2 = i * 2; (u32)j <= 0xB; j++) {
            up = i + 1;
            p = (u32 *)(base + (j + (i2 + i) * 4) * 4);
            q = (u32 *)(base + (j + (i2 + i) * 4) * 4);
            ok = 0;
            if (j >= 0 && up >= 0 && j <= 0xB && up <= 6)
                ok = 1;
            if (ok)
                pu = (u32 *)(base + (j + (up * 2 + up) * 4) * 4);
            else
                pu = NULL;
            down = i - 1;
            ok = 0;
            if (j >= 0 && down >= 0 && j <= 0xB && down <= 6)
                ok = 1;
            if (ok)
                pd = (u32 *)(base + (j + (down * 2 + down) * 4) * 4);
            else
                pd = NULL;
            res = func_0800AF3C(q, pu, pd);
            func_080CF72C(arg0, j * 2, i2 + 7, p, res);
        }
    }
}
