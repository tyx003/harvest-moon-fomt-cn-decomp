#include "prelude.h"
#undef EC
extern u8 D_080E5A20[];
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

M2C_UNK func_08000608(void *);                       /* extern */
void func_080A41EC(void *, i32);                     /* extern */

void func_080DC0E0(void *arg0, i32 arg1) {
    func_080A41EC(arg0 + 0x8C, 2);
    func_080A41EC(arg0 + 0x48, 2);
    func_080A41EC(arg0 + 8, 2);
    M2C_FIELD(arg0, i32 *, 4) = (i32)(D_080E5A20);
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
