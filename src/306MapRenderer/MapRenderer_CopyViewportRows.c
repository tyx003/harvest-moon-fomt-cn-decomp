#include "prelude.h"
#include "gbaio.h"
#undef EC

void func_080D0674(i32, i32, i32, void *);

i32 func_080A50A8(void *arg0) {
    i32 stride;
    void *dma;
    u32 i;

    stride = *(u16 *)((u8 *)arg0 + 0x24) * 2;
    dma = (void *)&REG_DMA3SAD;
    i = 0;
    do {
        i32 off = i * 8;
        u8 *p = (u8 *)arg0 + 0x0C;
        i32 ptr = *(i32 *)(p + off);
        u32 j = i + 1;
        if (ptr != 0) {
            i32 var5 = ptr;
            u8 *q = (u8 *)arg0 + 0x10;
            i32 var4 = *(i32 *)(q + off);
            i32 var6 = var4 + 0x540;
            do {
                func_080D0674(var5, var4, 0x8000001F, dma);
                var5 = var5 + stride;
                var4 = var4 + 0x40;
            } while (var4 != var6);
        }
        i = j;
    } while (i <= 2U);
    return 0;
}
