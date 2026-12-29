#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void func_0804E81C(i32, i32, i32, i32, i32, i32);
extern void func_0804EB50(i32, i32, i32, i32, i32);
extern i32 func_080D0692(i32, i32);
extern i32 func_080D0706(i32, i32);

void func_08074E7C(u8 *arg0, i32 arg1, i32 arg2) {
    i32 temp_r0;
    i32 temp_r5;
    i32 temp_r7;
    i32 var_r6;
    i32 base;
    u8 *temp_r8;

    var_r6 = 0x1A;
    temp_r8 = *(u8 **)(arg0 + 4);
    if (arg1 != 0) {
        temp_r0 = func_080D0706(arg1, 0x1E);
        if (temp_r0 != 0) {
            base = *(i32 *)(temp_r8 + 0x18);
            temp_r5 = arg2 << 6;
            func_0804E81C(base + temp_r5 + 0x34, 0x68, 2, 2, 0, 0x20);
            func_0804EB50(temp_r0, *(i32 *)(temp_r8 + 0x18) + temp_r5 + 0x32, 0x120, 0, 0x20);
            var_r6 = 0x16;
        }
        temp_r7 = func_080D0692(arg1, 0x1E) & 3;
        if (temp_r7 != 0) {
            var_r6 -= 4;
            base = *(i32 *)(temp_r8 + 0x18);
            temp_r5 = arg2 << 6;
            func_0804E81C(base + temp_r5 + (var_r6 * 2), 0x60, 4, 2, 0, 0x20);
            func_0804EB50(temp_r7, *(i32 *)(temp_r8 + 0x18) + temp_r5 + ((var_r6 - 1) * 2), 0x120, 0, 0x20);
            var_r6 -= 2;
        }
        temp_r7 = func_080D0692(arg1, 0x78);
        if (temp_r7 != 0) {
            var_r6 -= 2;
            base = *(i32 *)(temp_r8 + 0x18);
            temp_r5 = arg2 << 6;
            func_0804E81C(base + temp_r5 + (var_r6 * 2), 0x5C, 2, 2, 0, 0x20);
            func_0804EB50(temp_r7, *(i32 *)(temp_r8 + 0x18) + temp_r5 + ((var_r6 - 1) * 2), 0x120, 0, 0x20);
        }
    }
}
