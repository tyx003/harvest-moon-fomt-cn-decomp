#include "prelude.h"

#define FieldSpriteScatterGroup_UpdateInstances func_0803B03C
#undef EC
typedef void (*MPlayFunc)();
extern u8 D_080F11A8[];
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080F11A8[];
typedef i32 M2C_UNK;
#define M2C_FIELD(expr, type_ptr, offset) (*(type_ptr)((i8 *)(expr) + (offset)))
i32 func_0803B208(void *, i32, i32);
i32 func_0805E634(void *);
i32 func_080D30C8(void **, i32);
void FieldSpriteScatterGroup_UpdateInstances(void *arg0) {
    u32 sp0; i32 sp4; i32 sp8; u32 temp_r0_3; u32 var_r6; u32 var_r7; u32 var_r8; u8 temp_r2; void **temp_r0; void **temp_r0_2; void *temp_r1; void *var_r4; void *var_r5;
    temp_r2 = M2C_FIELD(arg0, u8 *, 0xE4);
    temp_r1 = (void *)((temp_r2 * 0x10) + (u32)D_080F11A8);
    var_r7 = 0; var_r8 = 0;
    if (temp_r2 == 0) goto two; if (temp_r2 == 1) goto three; two: sp0 = 2; goto after; three: sp0 = 3; after:
    temp_r0 = M2C_FIELD(arg0, void ***, 0);
    sp4 = func_080D30C8(temp_r0, M2C_FIELD(*temp_r0, i32 *, 0x18));
    temp_r0_2 = M2C_FIELD(arg0, void ***, 0);
    sp8 = func_080D30C8(temp_r0_2, M2C_FIELD(*temp_r0_2, i32 *, 0x1C));
    temp_r0_3 = M2C_FIELD(arg0, u32 *, 0xE8); var_r6 = 0;
    if (var_r6 < temp_r0_3) {
        var_r4 = (u8 *)arg0 + 0xEC; var_r5 = (void *)((var_r7 << 3) + (u32)temp_r1);
        do {
            if ((i32) (func_0805E634(var_r4) << 0x1D) < 0) func_0803B208(var_r4, sp4, sp8);
            var_r8 += 1;
            if (var_r8 >= sp0) {
                var_r5 = (u8 *)var_r5 + 8; var_r7 += 1;
                if (var_r7 > 1U) { var_r5 = temp_r1; var_r7 = 0; }
                var_r8 = 0;
            }
            M2C_FIELD(var_r4, i32 *, 0x14) = M2C_FIELD(var_r4, i32 *, 0x14) + M2C_FIELD(var_r5, i32 *, 0);
            M2C_FIELD(var_r4, i32 *, 0x18) = M2C_FIELD(var_r4, i32 *, 0x18) + M2C_FIELD(var_r5, i32 *, 4);
            var_r4 = (u8 *)var_r4 + 0x1C; var_r6 += 1;
        } while (var_r6 < temp_r0_3);
    }
}
