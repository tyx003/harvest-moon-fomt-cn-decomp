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

M2C_UNK func_080D30D0(void *, M2C_UNK, M2C_UNK, i32); /* extern */

void func_08093D4C(void *arg0, M2C_UNK arg1, M2C_UNK arg2, i32 arg3, i32 arg4, i32 arg5, i32 arg6, i32 arg7) {
    func_080D30D0(arg0, arg1, arg2, M2C_FIELD(M2C_FIELD(arg0, void **, 0), i32 *, 0x20));
    M2C_FIELD(arg0, i32 *, 0x14) = arg3;
    M2C_FIELD(arg0, i32 *, 0x20) = arg4;
    M2C_FIELD(arg0, i32 *, 0x24) = arg5;
    M2C_FIELD(arg0, i32 *, 0x28) = arg6;
    M2C_FIELD(arg0, i32 *, 0x2C) = arg7;
    M2C_FIELD(arg0, i32 *, 8) = 0x08100270;
    M2C_FIELD(arg0, i8 *, 0xD) = 0;
}
