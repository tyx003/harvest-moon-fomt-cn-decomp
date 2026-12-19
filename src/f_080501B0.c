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

M2C_UNK func_0804EE6C(void *);                       /* extern */
M2C_UNK func_08050170(void *);                       /* extern */
M2C_UNK func_080AD794(void *, i32, i32);             /* extern */
M2C_UNK func_080AD7AC(void *, u16);                  /* extern */

void func_080501B0(void *arg0, i32 arg1, u16 arg2, i32 arg3) {
    i32 temp_r0;
    void *temp_r4;

    temp_r0 = M2C_FIELD(arg0, i32 *, 8);
    if (temp_r0 >= 0) {
        if (temp_r0 <= 2) {
            func_08050170(arg0);
        } else if (temp_r0 <= 6) {
            func_0804EE6C(arg0 + 0xD0);
        }
    }
    temp_r4 = arg0 + 0xEC;
    func_080AD794(temp_r4, arg1, arg3);
    func_080AD7AC(temp_r4, arg2);
    M2C_FIELD(arg0, i32 *, 8) = 4;
}
