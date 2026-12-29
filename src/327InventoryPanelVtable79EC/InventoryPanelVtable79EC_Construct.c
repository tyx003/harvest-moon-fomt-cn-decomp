#include "prelude.h"
#undef EC

typedef struct { i32 a, b, c; } Rec12;
extern void func_080CA480(void *);
extern void func_080CA5C4(void *, i32);
extern void func_080D314C(void *, i32, u32);
extern u32 func_080D3330(i32);
extern u8 D_080E79EC[];

u8 *func_080CA7D4(u8 *arg0, i32 arg1, i32 arg2, u32 arg3, i32 arg4, u32 arg5) {
    Rec12 sp0;
    u32 *count;
    Rec12 *src;
    u32 n;
    Rec12 *dst;
    u8 *name;
    u32 len;
    u8 temp_r8;
    u32 cnt;

    temp_r8 = *(u8 *)&arg5;
    func_080CA5C4(arg0, arg2);
    *(u8 **)(arg0 + 0x210) = D_080E79EC;
    func_080CA480(&sp0);
    count = (u32 *)(arg0 + 0x214);
    cnt = arg3;
    src = &sp0;
    *count = 0;
    if (arg3 <= 8) {
        n = arg3;
        dst = (Rec12 *)(arg0 + 0x218);
        if (arg3 != 0) {
            do {
                if (dst != 0) {
                    *dst = *src;
                }
                n -= 1;
                dst += 1;
            } while (n != 0);
        }
        *count = cnt;
    }
    *(i32 *)(arg0 + 0x278) = arg1;
    arg0[0x27C] = temp_r8;
    func_080CA480(arg0 + 0x280);
    name = arg0 + 0x28C;
    len = func_080D3330(arg4);
    if (len > 8) {
        len = 8;
    }
    func_080D314C(name, arg4, len);
    name[len] = 0;
    *(u32 *)(arg0 + 0x298) = arg3;
    return arg0;
}
