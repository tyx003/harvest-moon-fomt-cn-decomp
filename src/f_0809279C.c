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

M2C_UNK func_0800F104();                             /* extern */
M2C_UNK func_0800F508(i32);                          /* extern */
M2C_UNK func_0800FCBC(i32, i32);                     /* extern */
M2C_UNK func_0809A6F8(i32, i32);                     /* extern */
M2C_UNK func_080A048C(i32, i32);                     /* extern */
M2C_UNK func_080CBF38(i32, i32, i32, i32, i32);      /* extern */
M2C_UNK func_080CC668(i32, i32, i32, i32);           /* extern */
i32 func_080CD994(void *, i32, i32);                 /* extern */

void func_0809279C(void *arg0, i32 arg1) {
    i32 temp_r4;
    i32 temp_r4_2;

    if (arg1 == 9) {
        func_0800F508(M2C_FIELD(arg0, i32 *, 0x100));
        func_080CC668(M2C_FIELD(arg0, i32 *, 0x7C), 0x083ED9FC, 0x160, 1);
    } else {
        temp_r4 = M2C_FIELD(arg0, i32 *, 0x104);
        func_0800FCBC(temp_r4, func_080CD994(arg0, arg1, 0));
        func_0800F104();
        temp_r4_2 = M2C_FIELD(arg0, i32 *, 0x7C);
        func_080CBF38(temp_r4_2, func_080CD994(arg0, arg1, 0), 0x083ED9FC, 0x160, 1);
    }
    func_0809A6F8(M2C_FIELD(arg0, i32 *, 8) + 0x1AA8, 0x64);
    func_080A048C(M2C_FIELD(arg0, i32 *, 8) + 0x1CD4, 1);
}
