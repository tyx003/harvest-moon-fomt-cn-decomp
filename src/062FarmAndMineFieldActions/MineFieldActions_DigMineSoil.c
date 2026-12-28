/* HMcn semantic names: generated ABI aliases */
#define MineFieldActions_DigMineSoil func_0801C86C
#include "prelude.h"

typedef struct { u16 f0, f1, f2, f3; } Rec0801CAEC;

i32 func_0801BF2C(void *, u16 *, void *);
i32 sub_0809D904(i32, u16, u16);
i32 sub_0809D9E4(i32, u16, u16, i32);
i32 sub_0809E0DC(i32, u16, u16);
i32 _call_via_r1(void *, i32);
i32 func_080AA570(i32, u16, u16, i32, i32);
void D_080AB0C4(i32, i32, i32, i32);

i32 MineFieldActions_DigMineSoil(void *arg0, u16 *arg1, i32 *arg2) {
    Rec0801CAEC rec;
    u32 *p;
    i32 w;
    u8 *base;
    i32 t5;
    i32 a4;
    i32 first;
    i32 flag;

    *arg2 = 0;
    if ((func_0801BF2C(arg0, arg1, &rec) << 24) != 0) {
        p = (u32 *)((u8 *)arg0 + 0x1038);
        w = *p + 0x2E58;
        base = (u8 *)w;
        if (sub_0809D904(w, rec.f2, rec.f3) == 4) {
            first = 1;
        } else {
            first = 0;
        }
        flag = first;
        *arg2 = sub_0809D9E4((i32)base, rec.f2, rec.f3, *p);
        if (_call_via_r1(arg0, *(i32 *)(*(void **)arg0 + 0x14)) == (u32)(*arg1 << 22) >> 22) {
            t5 = *(i32 *)((u8 *)arg0 + 4);
            a4 = sub_0809D904((i32)base, rec.f2, rec.f3);
            func_080AA570(t5, rec.f0, rec.f1, a4, sub_0809E0DC((i32)base, rec.f2, rec.f3));
            if (flag) {
                D_080AB0C4(*(i32 *)((u8 *)arg0 + 0x1028), rec.f0 * 8 + 8, rec.f1 * 8 + 0x10, 5);
            }
        }
        return flag;
    }
    return 0;
}
