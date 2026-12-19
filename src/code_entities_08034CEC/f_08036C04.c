#include "prelude.h"

typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
#define M2C_BITWISE(type, expr) ((type)(expr))
#define M2C_ERROR(desc) (0)
#define M2C_CARRY 0
#define M2C_OVERFLOW(a) (0)

i32 func_0809FDBC(i32);
i32 func_0809E510();
i32 func_0809E518(i32);
i32 func_08035874(void *);
void func_0803569C(void *, i32);
void func_080356D4(void *, i32);
typedef struct { u8 bytes[3]; u8 last; } __attribute__((aligned(4))) PayloadArg;

void func_08036C04(void *arg0) {
    i32 temp_r0;
    i32 var_r5;
    i32 var_r7;

    temp_r0 = func_0809FDBC(M2C_FIELD(arg0, i32 *, 0x34) + 0x1CD4);
    if (temp_r0 != 0) {
        var_r5 = 0x267;
        var_r7 = 0x26F;
        if (func_0809E510(*(PayloadArg *)&temp_r0) <= 0x3BU) {
            if ((func_08035874(arg0) << 0x18) != 0) {
                var_r5 = 0xC;
            }
        } else if ((func_08035874(arg0) << 0x18) != 0) {
            var_r5 = 0x277;
        } else if ((func_0809E518(temp_r0) << 0x18) == 0) {
            var_r5 = 0x26B;
            var_r7 = 0x273;
        }
        func_0803569C(arg0, var_r5);
        func_080356D4(arg0, var_r7);
    }
}
