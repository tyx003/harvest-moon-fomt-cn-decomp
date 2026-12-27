#define SavedActorVariant_Construct func_08021450
#include "prelude.h"
/* ABI: func_0801FDCC full prototype not applied; keep the original implicit-int call ABI for codegen parity. */
extern i32 func_0801FDCC();
/* ABI: func_0809AB4C is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0809AB4C();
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

M2C_UNK func_08021DDC(void *, i32, u8);              /* extern */
i32 func_08021E68(void *);                           /* extern */
u8 func_080D30C8(void *, i32);                       /* extern */
void *func_080D30CC(void **, i32, i32);              /* extern */

void *SavedActorVariant_Construct(void *arg0, void **arg1, i32 arg2) {
    M2C_UNK sp0[2];
    u32 var_r0;
    void *temp_r0;

    func_0809AB4C(sp0, arg2);
    func_0801FDCC(arg0, arg1, sp0, 0x782);
    M2C_FIELD(arg0, i32 *, 0x14) = 0x080E5868;
    M2C_FIELD(arg0, i32 *, 0x34) = arg2;
    M2C_FIELD(arg0, i8 *, 0x3D) = 0;
    temp_r0 = func_080D30CC(arg1, 0, M2C_FIELD(*arg1, i32 *, 0x40));
    var_r0 = 0;
    if (temp_r0 != NULL) {
        var_r0 = (u32) (0 - func_080D30C8(temp_r0, M2C_FIELD(M2C_FIELD(temp_r0, void **, 0x14), i32 *, 0x40))) >> 0x1F;
    }
    M2C_FIELD(arg0, i8 *, 0x3E) = (i8) var_r0;
    func_08021DDC(arg0, func_08021E68(arg0), M2C_FIELD(arg0, u8 *, 0x20));
    return arg0;
}
