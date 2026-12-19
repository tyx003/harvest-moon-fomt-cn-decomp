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

M2C_UNK func_080007EC(void *, i32);                  /* extern */
M2C_UNK func_080D30CC(void **, i32, i32);            /* extern */

void func_0807FFF4(void *arg0, i32 arg1) {
    void **temp_r1;
    void **temp_r1_2;

    M2C_FIELD(arg0, i32 *, 0) = 0x080E70B4;
    temp_r1 = M2C_FIELD(arg0, void ***, 8);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(*temp_r1, i32 *, 8));
    }
    temp_r1_2 = M2C_FIELD(arg0, void ***, 4);
    if (temp_r1_2 != NULL) {
        func_080D30CC(temp_r1_2, 3, M2C_FIELD(M2C_FIELD(temp_r1_2, void **, 4), i32 *, 8));
    }
    func_080007EC(arg0, arg1);
}
