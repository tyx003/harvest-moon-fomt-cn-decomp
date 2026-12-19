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

void func_080E1948(void *arg0, void **arg1) {
    void *temp_r0;
    void *temp_r1;
    void *temp_r3;

    temp_r3 = M2C_FIELD(arg0, void **, 8);
    M2C_FIELD(arg0, void **, 8) = (void *) M2C_FIELD(temp_r3, void **, 0xC);
    temp_r0 = M2C_FIELD(temp_r3, void **, 0xC);
    if (temp_r0 != NULL) {
        M2C_FIELD(temp_r0, void **, 4) = arg0;
    }
    M2C_FIELD(temp_r3, void **, 4) = (void *) M2C_FIELD(arg0, void **, 4);
    if (arg0 == *arg1) {
        *arg1 = temp_r3;
    } else {
        temp_r1 = M2C_FIELD(arg0, void **, 4);
        if (arg0 == M2C_FIELD(temp_r1, void **, 0xC)) {
            M2C_FIELD(temp_r1, void **, 0xC) = temp_r3;
        } else {
            M2C_FIELD(temp_r1, void **, 8) = temp_r3;
        }
    }
    M2C_FIELD(temp_r3, void **, 0xC) = arg0;
    M2C_FIELD(arg0, void **, 4) = temp_r3;
}
