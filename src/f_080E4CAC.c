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

M2C_UNK func_080CFAE4();                             /* extern */

void func_080E4CAC(void *arg0) {
    M2C_UNK *temp_r0;
    M2C_UNK *temp_r0_2;
    M2C_UNK *temp_r0_3;
    M2C_UNK *var_r4;

    temp_r0 = M2C_FIELD(arg0, M2C_UNK **, 4);
    var_r4 = M2C_FIELD(temp_r0, M2C_UNK **, 0);
    if (var_r4 != temp_r0) {
        do {
            temp_r0_2 = var_r4;
            var_r4 = (void *)(*var_r4);
            if (temp_r0_2 != NULL) {
                func_080CFAE4();
            }
        } while (var_r4 != M2C_FIELD(arg0, M2C_UNK **, 4));
    }
    temp_r0_3 = M2C_FIELD(arg0, M2C_UNK **, 4);
    M2C_FIELD(temp_r0_3, M2C_UNK **, 0) = temp_r0_3;
    M2C_FIELD(temp_r0_3, M2C_UNK **, 4) = temp_r0_3;
}
