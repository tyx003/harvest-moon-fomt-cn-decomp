#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_080D6650(void *p);

void func_080D6734(u8 *arg0, u32 arg1, u32 arg2) {
    u32 cap;
    u32 *sel;
    u32 *p;
    u32 sum;
    u32 b;
    u32 mask;
    u8 result;
    u8 flag;
    u8 zero;

    if (arg1 > 0x3F) return;
    if (arg2 == 0) return;
    if (arg1 == 0 && arg2 > 0x3F) {
        func_080D6650(arg0);
        return;
    }
    if (arg1 < 0x20) {
        u32 *q;
        cap = 0x20 - arg1;
        q = &arg2;
        sel = &cap;
        p = q;
        if (arg2 > cap) p = sel;
        mask = ((1 << *p) - 1) << arg1;
        *(u32 *)(arg0 + 4) |= mask;
    }
    sum = arg1 + arg2;
    if (sum > 0x20) {
        u32 t;
        b = 0;
        if (arg1 > 0x1F) b = arg1 - 0x20;
        sum -= 0x20;
        t = sum - b;
        mask = ((1 << t) - 1) << b;
        *(u32 *)(arg0 + 8) |= mask;
    }
    result = 0;
    flag = 0;
    if (*(u32 *)(arg0 + 4) + 1 == 0) flag = 1;
    if (flag != 0) {
        flag = 0;
        if (*(u32 *)(arg0 + 8) + 1 == 0) flag = 1;
        if (flag != 0) result = 1;
    }
    zero = 0;
    arg0[0] = result;
    arg0[1] = zero;
}
