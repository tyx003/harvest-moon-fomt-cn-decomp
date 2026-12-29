#include "prelude.h"
#undef EC

i32 func_080ABAA8(u8 *arg0, u16 *arg1)
{
    u32 *base;
    u8 *rows;
    u32 w;
    i32 x0, x1, y0, y1;
    i32 i, j, flat, wordOfs;
    u8 *bp;
    u32 v;

    x0 = (i32)(*(u16 *)arg1 << 16) >> 19;
    y0 = (*(i16 *)(arg1 + 2) + 7) >> 3;
    x1 = (i32)(*(u16 *)(arg1 + 1) << 16) >> 19;
    y1 = (*(i16 *)(arg1 + 3) + 7) >> 3;
    base = *(u32 **)arg0;
    w = *(u16 *)(arg0 + 8);
    if (base == 0)
        goto fail;
    if (x0 < 0)
        goto fail;
    if ((u32)y0 > w)
        goto fail;
    if (x1 < 0)
        goto fail;
    if (y1 > *(u16 *)(arg0 + 10))
        goto fail;
    rows = *(u8 **)(arg0 + 4);
    i = x1;
    if (i < y1) {
        flat = (i32)w * i;
        do {
            j = x0;
            if (j < y0) {
                wordOfs = (j + flat) * 4;
                bp = (u8 *)(j + (flat + (i32)(u32)rows));
                do {
                    u32 *cell;
                    if (rows != 0)
                        cell = (u32 *)((u8 *)base + *bp * 4);
                    else
                        cell = (u32 *)((u8 *)base + wordOfs);
                    v = *cell;
                    if ((v << 31) != 0)
                        goto fail;
                    if ((i32)(v << 30) < 0)
                        goto fail;
                    wordOfs += 4;
                    bp++;
                    j++;
                } while (j < y0);
            }
            flat += (i32)w;
            i++;
        } while (i < y1);
    }
    return 0;
fail:
    return 1;
}
