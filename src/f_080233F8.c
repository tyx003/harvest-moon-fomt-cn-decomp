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

M2C_UNK func_0801FE58(void *, i32);                  /* extern */
M2C_UNK func_08032118(void *, i32, i32);             /* extern */
i32 func_0809AC68(i32);                              /* extern */
M2C_UNK func_0809ACB0(i32);                          /* extern */
M2C_UNK func_0809ACE0(i32, i32);                     /* extern */
i32 func_0809AF3C(i32);                              /* extern */
i32 func_0809AF44(i32);                              /* extern */
M2C_UNK func_0809B07C(i32);                          /* extern */
u32 func_080AB1C0(i32);                              /* extern */

void func_080233F8(void *arg0) {
    if ((func_0809AC68(M2C_FIELD(arg0, i32 *, 0x34)) << 0x18) == 0) {
        func_0809ACE0(M2C_FIELD(arg0, i32 *, 0x34), 1);
        func_0809ACB0(M2C_FIELD(arg0, i32 *, 0x34));
    }
    if (((func_0809AF3C(M2C_FIELD(arg0, i32 *, 0x34)) << 0x18) != 0) && (func_080AB1C0(0x64) <= 0x1DU)) {
        func_0809B07C(M2C_FIELD(arg0, i32 *, 0x34));
    }
    if ((func_0809AF44(M2C_FIELD(arg0, i32 *, 0x34)) << 0x18) == 0) {
        func_08032118(arg0, 1, 0);
        func_0801FE58(arg0, 0xA1);
    }
}
