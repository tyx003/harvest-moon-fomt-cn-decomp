#include "prelude.h"
#undef EC

typedef struct UnkACB20Rec { i32 w; u8 b; } UnkACB20Rec;

void func_080D30C8(void *object, void *method);
i32 func_080D30CC(void *object, i32 arg, i32 method);
i32 func_0805E634(void *arg);
void func_080AADB8(i32 arg);

void func_080AC528(u8 *arg0, i32 *arg1)
{
    u8 **p;
    u8 **end;
    u8 *obj;
    u8 *el;
    u8 *zero;
    i32 b;
    i32 r;
    i32 res;
    u8 *rp;
    UnkACB20Rec rec;

    func_080D30C8(*(void **)(arg0 + 4), *(void **)(*(u32 *)(*(u8 **)(arg0 + 4) + 0x90) + 0xC));
    if (*(i32 *)(arg0 + 0x1028) != 0)
        func_080AADB8(*(i32 *)(arg0 + 0x1028));
    obj = *(u8 **)(arg0 + 0x102C);
    if (((0 - (i32)obj) | (i32)obj) < 0) {
        u8 *slot = arg0 + 0x102C;
        if (*(u8 *)(slot + 8) != 0) {
            b = *(u8 *)(slot + 9) - 1;
            zero = NULL;
            *(u8 *)(slot + 9) = b;
            if ((b << 24) == 0) {
                if (zero != *(void **)slot && *(void **)slot != NULL)
                    func_080D30CC(*(void **)slot, 3, *(i32 *)(*(u32 *)(*(u8 **)slot + 0x24) + 8));
                *(void **)slot = 0;
            } else {
                obj = *(u8 **)slot;
                if (*(u8 *)(obj + 0x3F) == 0) {
                    if ((func_0805E634(obj + 0x28) << 30) < 0)
                        *(u8 *)(obj + 0x3C) = 1;
                } else {
                    *(u8 *)(obj + 0x3F) = (u8)(u32)zero;
                }
            }
            *(u8 *)(slot + 0xA) = (*(u8 *)(slot + 0xA) + 1) & 7;
        } else {
            if (*(u8 *)(obj + 0x3F) == 0) {
                r = func_0805E634(obj + 0x28);
                if ((r << 30) < 0)
                    *(u8 *)(obj + 0x3C) = 1;
                res = r;
            } else {
                *(u8 *)(obj + 0x3F) = 0;
                res = 2;
            }
            if ((res << 29) < 0) {
                void *zero2 = NULL;
                if (zero2 != *(void **)slot && *(void **)slot != NULL)
                    func_080D30CC(*(void **)slot, 3, *(i32 *)(*(u32 *)(*(u8 **)slot + 0x24) + 8));
                *(void **)slot = zero2;
            }
        }
    }
    p = (u8 **)(arg0 + 8);
    end = (u8 **)(arg0 + 0x198);
    rp = (u8 *)&rec;
    rec.w = *arg1;
    rp[4] = 0;
    while (p != end) {
        el = *p;
        if (el != NULL)
            func_080D30CC(el, (i32)&rec, *(i32 *)(*(u32 *)(el + 0x14) + 0x2C));
        p++;
    }
}
