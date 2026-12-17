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

u32 func_0809E0C0(i32, i32);                         /* extern */
i32 func_0809FD54(i32, i32);                         /* extern */

i32 func_080750AC(void *arg0, i32 arg1) {
    i32 temp_r0;
    i32 var_r4;
    i32 var_r6;
    u32 temp_r0_2;
    u32 var_r5;

    var_r5 = 0;
    var_r6 = 0;
    var_r4 = 0;
    do {
        temp_r0 = func_0809FD54(M2C_FIELD(arg0, i32 *, 0x58C) + 0x1CD4, var_r4);
        if (temp_r0 != 0) {
            temp_r0_2 = func_0809E0C0(temp_r0, arg1);
            if (var_r5 < temp_r0_2) {
                var_r6 = var_r4;
                var_r5 = temp_r0_2;
            }
        }
        var_r4 += 1;
    } while (var_r4 <= 6);
    return var_r6;
}
