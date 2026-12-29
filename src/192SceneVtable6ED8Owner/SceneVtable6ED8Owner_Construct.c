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

i32 func_080005D4(i32);                              /* extern */
i32 func_08069DA4(i32, void ***, i32, i32);          /* extern */
M2C_UNK func_080D30CC(void **, i32, i32);            /* extern */

void *func_0806D6C0(void *arg0, void ***arg1, i32 arg2, i32 arg3) {
    void **sp0;
    void **temp_r1;
    void **temp_r4;

    M2C_FIELD(arg0, i32 *, 0) = 0x080E6EE4;
    temp_r1 = *arg1;
    *arg1 = NULL;
    sp0 = temp_r1;
    M2C_FIELD(arg0, i32 *, 4) = func_08069DA4(func_080005D4(0x3BF8), &sp0, arg2, arg3);
    temp_r4 = *arg1;
    if (temp_r4 != NULL) {
        func_080D30CC(temp_r4, 3, M2C_FIELD(*temp_r4, i32 *, 8));
    }
    return arg0;
}
