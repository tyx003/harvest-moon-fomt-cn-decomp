/* HMcn semantic names: generated ABI aliases */
#define SceneContext_AuxiliaryContainerDestroy func_08008A70
#define ScreenFade_StateDestroy func_0800932C
#define IntrusiveTaskList_Destroy func_080098E4
#include "prelude.h"
#undef EC
extern u8 D_080E5048[];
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
M2C_UNK SceneContext_AuxiliaryContainerDestroy(void *, i32);                  /* extern */
M2C_UNK ScreenFade_StateDestroy(i32, i32);                     /* extern */
M2C_UNK IntrusiveTaskList_Destroy(void *, i32);                  /* extern */
M2C_UNK func_08050A98(i32, i32);                     /* extern */
M2C_UNK func_080CFAE4();                             /* extern */
M2C_UNK func_080D30CC(void **, i32, i32);            /* extern */

void func_080DA8A0(void *arg0, i32 arg1) {
    i32 temp_r0;
    i32 temp_r0_2;
    i32 temp_r1_6;
    i32 var_r0;
    void **temp_r1;
    void **temp_r1_2;
    void **temp_r1_3;
    void **temp_r1_4;
    void **temp_r1_5;

    M2C_FIELD(arg0, i32 *, 0xF4) = (i32)(D_080E5048);
    func_08000608(M2C_FIELD(arg0, void **, 0xF0));
    if (M2C_FIELD(arg0, i32 *, 0xD0) != 0) {
        func_080CFAE4();
    }
    temp_r1 = M2C_FIELD(arg0, void ***, 0xB8);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(M2C_FIELD(temp_r1, void **, 4), i32 *, 8));
    }
    temp_r1_2 = M2C_FIELD(arg0, void ***, 0xB4);
    if (temp_r1_2 != NULL) {
        func_080D30CC(temp_r1_2, 3, M2C_FIELD(M2C_FIELD(temp_r1_2, void **, 4), i32 *, 8));
    }
    temp_r1_3 = M2C_FIELD(arg0, void ***, 0xB0);
    if (temp_r1_3 != NULL) {
        func_080D30CC(temp_r1_3, 3, M2C_FIELD(*temp_r1_3, i32 *, 8));
    }
    temp_r0 = M2C_FIELD(arg0, i32 *, 0xAC);
    if (temp_r0 != 0) {
        func_08050A98(temp_r0, 3);
    }
    temp_r1_4 = M2C_FIELD(arg0, void ***, 0xA8);
    if (temp_r1_4 != NULL) {
        func_080D30CC(temp_r1_4, 3, M2C_FIELD(*temp_r1_4, i32 *, 8));
    }
    temp_r1_5 = M2C_FIELD(arg0, void ***, 0xA4);
    if (temp_r1_5 != NULL) {
        func_080D30CC(temp_r1_5, 3, M2C_FIELD(*temp_r1_5, i32 *, 8));
    }
    temp_r0_2 = M2C_FIELD(arg0, i32 *, 0xA0);
    if (temp_r0_2 != 0) {
        ScreenFade_StateDestroy(temp_r0_2, 3);
    }
    IntrusiveTaskList_Destroy(arg0 + 0x6C, 2);
    SceneContext_AuxiliaryContainerDestroy(arg0 + 0x68, 2);
    temp_r1_6 = M2C_FIELD(arg0, i32 *, 4);
    var_r0 = M2C_FIELD(arg0, i32 *, 0);
    if (var_r0 != temp_r1_6) {
        do {
            var_r0 += 0x10;
        } while (var_r0 != temp_r1_6);
    }
    if (M2C_FIELD(arg0, i32 *, 0) != 0) {
        func_080CFAE4();
    }
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
