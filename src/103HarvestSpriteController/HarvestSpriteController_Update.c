#define HarvestSpriteController_Update func_08034834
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

M2C_UNK func_080323A0();                             /* extern */
i32 UpdateAnimationPlayback(void *);                           /* extern */

void HarvestSpriteController_Update(void *arg0) {
    i8 *var_r1;
    i8 var_r0;

    func_080323A0();
    if (M2C_FIELD(arg0, u16 *, 0xD0) != 0) {
        var_r1 = arg0 + 0xCB;
        if (M2C_FIELD(arg0, u8 *, 0xCB) == 0) {
            if ((i32) (UpdateAnimationPlayback(arg0 + 0xB4) << 0x1E) < 0) {
                var_r1 = arg0 + 0xC8;
                var_r0 = 1;
                goto block_5;
            }
        } else {
            var_r0 = 0;
block_5:
            *var_r1 = var_r0;
        }
        M2C_FIELD(arg0, u16 *, 0xD0) = (u16) (M2C_FIELD(arg0, u16 *, 0xD0) - 1);
    }
}
