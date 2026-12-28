#define SavedActorLifecycle_Construct func_080200A4
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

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

M2C_UNK func_0801FDCC(void *, void **, M2C_UNK *, i32); /* extern */
M2C_UNK func_080201A4(void *, i32);                  /* extern */
M2C_UNK func_08020F78(void *, i32, u8);              /* extern */
i32 func_08020FF8(void *);                           /* extern */
M2C_UNK func_08038108(void *, i32, i32, u16, i32);   /* extern */
M2C_UNK func_0809AB4C(M2C_UNK *, void *);            /* extern */
void *func_080D30CC(void **, i32, i32);              /* extern */

void *SavedActorLifecycle_Construct(void *arg0, void **arg1, void *arg2, i32 arg3) {
    M2C_UNK sp4[2];
    void *temp_r0;

    func_0809AB4C(sp4, arg2);
    func_0801FDCC(arg0, arg1, sp4, 0x340);
    M2C_FIELD(arg0, i32 *, 0x14) = 0x080E5908;
    M2C_FIELD(arg0, void **, 0x34) = arg2;
    M2C_FIELD(arg0, i32 *, 0x38) = arg3;
    M2C_FIELD(arg0, i8 *, 0x40) = 0;
    if (M2C_FIELD(arg2, i32 *, 0x20) == 5) {
        temp_r0 = func_080D30CC(arg1, 0x4B, M2C_FIELD(*arg1, i32 *, 0x40));
        if (temp_r0 != NULL) {
            if (M2C_FIELD(temp_r0, u16 *, 4) == M2C_FIELD(arg0, u16 *, 4)) {
                func_08038108(temp_r0, M2C_FIELD(arg0, i32 *, 8), M2C_FIELD(arg0, i32 *, 0xC), M2C_FIELD(arg0, u16 *, 0x22), (i32) M2C_FIELD(arg0, u8 *, 0x20));
            } else {
                func_080201A4(arg0, 0);
            }
        }
    }
    func_08020F78(arg0, func_08020FF8(arg0), M2C_FIELD(arg0, u8 *, 0x20));
    return arg0;
}
