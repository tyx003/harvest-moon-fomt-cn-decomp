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

i32 func_0805E5D8(void *);                           /* extern */

i32 func_0801FEC4(void *arg0) {
    i16 temp_r1;
    i32 temp_r0;
    i32 var_r4;
    u32 var_r1;
    void *temp_r2;

    temp_r0 = M2C_FIELD(arg0, i32 *, 0x10);
    if (temp_r0 != 0) {
        var_r4 = 0;
        temp_r2 = (void *)(temp_r0 + 0x30);
        var_r1 = 0;
        if (M2C_FIELD(temp_r2, u16 *, 0xE) != 0) {
            temp_r1 = M2C_FIELD(temp_r2, i16 *, 0x10);
            var_r1 = (u32) ((0 - temp_r1) | temp_r1) >> 0x1F;
        }
        if ((var_r1 == 0) || ((func_0805E5D8(temp_r2) << 0x18) != 0)) {
            var_r4 = 1;
        }
        return var_r4;
    }
    return 1;
}
