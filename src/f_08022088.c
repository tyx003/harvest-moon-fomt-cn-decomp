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

M2C_UNK func_08032424(void *, i32);                  /* extern */
i8 func_08032694(u16, i16, i16);                     /* extern */

void func_08022088(void *arg0, i32 arg1) {
    void *temp_r2;

    temp_r2 = M2C_FIELD(arg0, void **, 0);
    M2C_FIELD(arg0, i8 *, 0x8B) = func_08032694(M2C_FIELD(temp_r2, u16 *, 4), M2C_FIELD(temp_r2, i16 *, 0xA), M2C_FIELD(temp_r2, i16 *, 0xE));
    func_08032424(arg0, arg1);
}
