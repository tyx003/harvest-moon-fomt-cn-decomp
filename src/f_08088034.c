#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* machine draft (m2c), tried by autopilot */
#ifndef M2C_DEFINES
#define M2C_DEFINES
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)
#endif

i32 *func_0800B7EC(i32, i32);                        /* extern */
u16 func_0800DCC0(M2C_UNK *);                        /* extern */
M2C_UNK func_0800DE98(M2C_UNK *, i32 *);             /* extern */
i32 func_0800DEBC(i32 *);                            /* extern */
i32 func_0800DED0(i32 *);                            /* extern */
M2C_UNK func_080CBF38(i32, u32, i32, u16, i32);      /* extern */
M2C_UNK func_080CC5FC(i32, u32);                     /* extern */

void func_08088034(void *arg0, i32 arg1) {
    i32 sp4;
    M2C_UNK sp8;
    u16 temp_r4;
    u32 var_r5;

    var_r5 = 0;
    do {
        sp4 = *func_0800B7EC(M2C_FIELD(arg0, i32 *, 0x104), (arg1 * 8) + var_r5);
        if ((func_0800DEBC(&sp4) << 0x18) == 0) {
            func_0800DE98(&sp8, &sp4);
            temp_r4 = func_0800DCC0(&sp8);
            func_080CBF38(M2C_FIELD(arg0, i32 *, 0x7C), var_r5, 0x083ED9FC, temp_r4, func_0800DED0(&sp4));
        } else {
            func_080CC5FC(M2C_FIELD(arg0, i32 *, 0x7C), var_r5);
        }
        var_r5 += 1;
    } while (var_r5 <= 7U);
}
