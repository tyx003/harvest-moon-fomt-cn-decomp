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

i32 func_08050AC0(void *);                           /* extern */
i32 func_08050B7C(void *);                           /* extern */
M2C_UNK func_08050BBC(void *, i32, i32, i32, i32, i32, i32); /* extern */

i32 func_08093704(void *arg0) {
    i32 temp_r0;
    i32 temp_r0_2;
    i32 var_r6;
    void *temp_r4;
    void *temp_r5;

    var_r6 = 0;
    temp_r0 = M2C_FIELD(arg0, i32 *, 0x3E4);
    switch (temp_r0) {                              /* switch 1; irregular */
    case 0:                                         /* switch 1 */
        temp_r5 = arg0 + 0x1D0;
        if (func_08050AC0(temp_r5) == 3) {
            M2C_FIELD(arg0, i32 *, 0x3E4) = 1;
            func_08050BBC(temp_r5, 0x080FFF24, 0x080FFF2C, 0x080FFF34, 0, 0, 0);
        }
        break;
    case 1:                                         /* switch 1 */
        temp_r4 = arg0 + 0x1D0;
        if (func_08050AC0(temp_r4) == 3) {
            temp_r0_2 = func_08050B7C(temp_r4);
            switch (temp_r0_2) {                    /* switch 2; irregular */
            case 1:                                 /* switch 2 */
                var_r6 = 2;
                break;
            case 2:                                 /* switch 2 */
                var_r6 = 3;
                break;
            }
        }
        break;
    }
    return var_r6;
}
