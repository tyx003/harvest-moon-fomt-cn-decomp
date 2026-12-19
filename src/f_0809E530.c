#include "prelude.h"
#undef EC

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

M2C_UNK func_0809DE20(void *, i32);                  /* extern */
i32 func_080D0688(i32, i32);                         /* extern */
i32 func_080D099C();                                 /* extern */

void func_0809E530(void *arg0) {
    u8 temp_r0;

    func_0809DE20(arg0, func_080D0688(func_080D099C(), 0x64));
    temp_r0 = M2C_FIELD(arg0, u8 *, 0x25);
    if ((u32) temp_r0 <= 0xFEU) {
        M2C_FIELD(arg0, u8 *, 0x25) = (u8) (temp_r0 + 1);
    }
}
