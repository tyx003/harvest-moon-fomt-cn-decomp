#include "prelude.h"

#define AnimatedTilemapWindow_Construct func_0803BB90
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

i32 func_080005D4(i32);                              /* extern */
i32 func_0803B660(i32, M2C_UNK, M2C_UNK, M2C_UNK, i32, i32, i32, i32, i32); /* extern */

void *AnimatedTilemapWindow_Construct(void *arg0, M2C_UNK arg1, M2C_UNK arg2, M2C_UNK arg3, i32 arg4, i32 arg5, i32 arg6, i32 arg7, i32 arg8) {
    M2C_FIELD(arg0, i32 *, 4) = 0x080E6BB8;
    M2C_FIELD(arg0, i32 *, 0) = func_0803B660(func_080005D4(0x64), arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8);
    return arg0;
}
