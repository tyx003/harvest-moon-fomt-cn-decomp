#include "prelude.h"
#undef EC

extern u8 D_08106C54[];
extern u8 D_08106E80[];
extern u8 D_08106E8C[];
i32 func_0800BF9C(void *);
i32 func_0800BFF4(void *);
void func_080A4988(void *, i32);
void func_080A54E8(void *, u8 *, i32, i32);

void func_080A5F5C(u8 *obj, i32 param)
{
    u8 *base;

    func_080A4988(obj, param);
    base = *(u8 **)(obj + 0x94);
    switch (*(u32 *)obj) {
    case 0x1D:
        if (*(u8 *)(obj + 0x98) != 0) {
            *(u8 *)(obj + 0x98) = 0;
            if ((func_0800BF9C(*(u8 **)(obj + 0x94) + 0x1F4) << 24) != 0) {
                if (func_0800BFF4(*(u8 **)(obj + 0x94) + 0x1F4) == 0x5F)
                    func_080A54E8(obj, D_08106C54, 1, param);
                else
                    func_080A54E8(obj, D_08106C54, 2, param);
            } else {
                func_080A54E8(obj, D_08106C54, 0, param);
            }
        }
        break;
    case 6:
        if ((((u32)*(u8 *)(base + 0x21A0) << 30) >> 30) != 1)
            break;
        {
            u8 *slot = obj + 0xB4;
            u8 *tbl = D_08106E80;
            if (slot[1] != 0) {
                u8 zero = 0;
                u16 n;
                u32 t;
                i32 wrap;
                slot[1] = zero;
                func_080A54E8(obj, tbl, slot[0], param);
                n = *(u16 *)(*(u8 **)(tbl + 4) + 2);
                wrap = 0;
                t = slot[0] + 1;
                slot[0] = t;
                if ((u8)t == n)
                    wrap = 1;
                if (wrap)
                    slot[0] = zero;
            }
        }
        {
            u8 *slot = obj + 0xB8;
            u8 *tbl = D_08106E8C;
            if (slot[1] != 0) {
                u8 zero = 0;
                u16 n;
                u32 t;
                i32 wrap;
                slot[1] = zero;
                func_080A54E8(obj, tbl, slot[0], param);
                n = *(u16 *)(*(u8 **)(tbl + 4) + 2);
                wrap = 0;
                t = slot[0] + 1;
                slot[0] = t;
                if ((u8)t == n)
                    wrap = 1;
                if (wrap)
                    slot[0] = zero;
            }
        }
        break;
    }
}
