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

i32 func_080D30C8(void *, i32);                      /* extern */

void func_08093B0C(void *arg0) {
    i32 var_r0;

    if ((func_080D30C8(arg0, M2C_FIELD(M2C_FIELD(arg0, void **, 0), i32 *, 0x40)) << 0x18) != 0) {
        if ((func_080D30C8(arg0, M2C_FIELD(M2C_FIELD(arg0, void **, 0), i32 *, 0x48)) << 0x18) != 0) {
            var_r0 = 0x08100248;
        } else if ((func_080D30C8(arg0, M2C_FIELD(M2C_FIELD(arg0, void **, 0), i32 *, 0x54)) << 0x18) != 0) {
            if ((func_080D30C8(arg0, M2C_FIELD(M2C_FIELD(arg0, void **, 0), i32 *, 0x58)) << 0x18) != 0) {
                var_r0 = 0x081001A8;
            } else {
                M2C_FIELD(arg0, i8 *, 0xC) = 1;
                var_r0 = 0x081001D0;
            }
        } else {
            M2C_FIELD(arg0, i32 *, 0x10) = 3;
            var_r0 = 0x08100220;
        }
        M2C_FIELD(arg0, i32 *, 8) = var_r0;
    }
}
