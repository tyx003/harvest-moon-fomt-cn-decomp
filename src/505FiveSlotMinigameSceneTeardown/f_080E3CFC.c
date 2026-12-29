/* HMcn semantic names: generated ABI aliases */
#define SceneContext_Destroy func_080086C4
#define IntrusiveTaskList_NodeDestroy func_080098B4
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

M2C_UNK func_08000608(i32);
M2C_UNK SceneContext_Destroy(void *, i32);
void IntrusiveTaskList_NodeDestroy(void *, i32);
M2C_UNK func_08050A98(i32, i32);
M2C_UNK func_080D30CC(void **, i32, i32);
/* ABI: func_080D30CC is the _call_via_r2 veneer; arguments pass through in r0-r2. Casts below keep this TU target signature. */
M2C_UNK func_080E3FF8(i32, i32);

// Tears down the object: releases the arrays and sub-objects it owns (each array
// is freed back to front), then runs the base class destructor.
void func_080E3CFC(void *obj, i32 flags) {
    i32 *var_r4;
    i32 *var_r4_2;
    i32 *var_r4_3;
    i32 *var_r4_4;
    i32 *var_r4_5;
    i32 *var_r4_6;
    i32 *var_r4_7;
    i32 temp_r0_8;
    void **temp_r1;
    void **temp_r1_2;
    void **temp_r1_3;
    void **temp_r1_4;
    void **temp_r1_5;
    void **temp_r1_6;
    void **temp_r1_7;
    void **temp_r1_8;
    void **temp_r1_9;
    void *temp_r0;
    void *temp_r0_2;
    void *temp_r0_3;
    void *temp_r0_4;
    void *temp_r0_5;
    void *temp_r0_6;
    void *temp_r0_7;

    func_080E3FF8((i32)obj + 0x888, 2);
    IntrusiveTaskList_NodeDestroy(obj + 0x82C, 2);
    IntrusiveTaskList_NodeDestroy(obj + 0x820, 2);
    func_08000608(M2C_FIELD(obj, i32 *, 0x7E8));
    func_08000608(M2C_FIELD(obj, i32 *, 0x7E4));
    func_08000608(M2C_FIELD(obj, i32 *, 0x7C0));
    func_08000608(M2C_FIELD(obj, i32 *, 0x7BC));
    temp_r0 = obj + 0x708;
    if (temp_r0 != NULL) {
        var_r4 = obj + 0x71C;
        if (temp_r0 != var_r4) {
            do {
                var_r4 -= 1;
                func_08000608(*var_r4);
            } while ((obj + 0x708) != var_r4);
        }
    }
    temp_r0_2 = obj + 0x6F4;
    if (temp_r0_2 != NULL) {
        var_r4_2 = obj + 0x708;
        if (temp_r0_2 != var_r4_2) {
            do {
                var_r4_2 -= 1;
                func_08000608(*var_r4_2);
            } while ((obj + 0x6F4) != var_r4_2);
        }
    }
    temp_r0_3 = obj + 0x6E0;
    if (temp_r0_3 != NULL) {
        var_r4_3 = obj + 0x6F4;
        if (temp_r0_3 != var_r4_3) {
            do {
                var_r4_3 -= 1;
                func_08000608(*var_r4_3);
            } while ((obj + 0x6E0) != var_r4_3);
        }
    }
    temp_r0_4 = obj + 0x62C;
    if (temp_r0_4 != NULL) {
        var_r4_4 = obj + 0x640;
        if (temp_r0_4 != var_r4_4) {
            do {
                var_r4_4 -= 1;
                func_08000608(*var_r4_4);
            } while ((obj + 0x62C) != var_r4_4);
        }
    }
    temp_r0_5 = obj + 0x618;
    if (temp_r0_5 != NULL) {
        var_r4_5 = obj + 0x62C;
        if (temp_r0_5 != var_r4_5) {
            do {
                var_r4_5 -= 1;
                func_08000608(*var_r4_5);
            } while ((obj + 0x618) != var_r4_5);
        }
    }
    temp_r0_6 = obj + 0x564;
    if (temp_r0_6 != NULL) {
        var_r4_6 = obj + 0x578;
        if (temp_r0_6 != var_r4_6) {
            do {
                var_r4_6 -= 1;
                func_08000608(*var_r4_6);
            } while ((obj + 0x564) != var_r4_6);
        }
    }
    temp_r0_7 = obj + 0x550;
    if (temp_r0_7 != NULL) {
        var_r4_7 = obj + 0x564;
        if (temp_r0_7 != var_r4_7) {
            do {
                var_r4_7 -= 1;
                func_08000608(*var_r4_7);
            } while ((obj + 0x550) != var_r4_7);
        }
    }
    func_08000608(M2C_FIELD(obj, i32 *, 0x52C));
    func_08000608(M2C_FIELD(obj, i32 *, 0x528));
    func_08000608(M2C_FIELD(obj, i32 *, 0x504));
    func_08000608(M2C_FIELD(obj, i32 *, 0x500));
    func_08000608(M2C_FIELD(obj, i32 *, 0x4DC));
    func_08000608(M2C_FIELD(obj, i32 *, 0x4D8));
    func_08000608(M2C_FIELD(obj, i32 *, 0x4B4));
    func_08000608(M2C_FIELD(obj, i32 *, 0x4B0));
    func_08000608(M2C_FIELD(obj, i32 *, 0x48C));
    func_08000608(M2C_FIELD(obj, i32 *, 0x488));
    func_08000608(M2C_FIELD(obj, i32 *, 0x464));
    func_08000608(M2C_FIELD(obj, i32 *, 0x460));
    temp_r1 = M2C_FIELD(obj, void ***, 0x43C);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(M2C_FIELD(temp_r1, void **, 8), i32 *, 0xC));
    }
    temp_r1_2 = M2C_FIELD(obj, void ***, 0x438);
    if (temp_r1_2 != NULL) {
        func_080D30CC(temp_r1_2, 3, (i32)M2C_FIELD(*temp_r1_2, void **, 8));
    }
    temp_r1_3 = M2C_FIELD(obj, void ***, 0x434);
    if (temp_r1_3 != NULL) {
        func_080D30CC(temp_r1_3, 3, (i32)M2C_FIELD(*temp_r1_3, void **, 8));
    }
    temp_r1_4 = M2C_FIELD(obj, void ***, 0x430);
    if (temp_r1_4 != NULL) {
        func_080D30CC(temp_r1_4, 3, (i32)M2C_FIELD(*temp_r1_4, void **, 8));
    }
    temp_r1_5 = M2C_FIELD(obj, void ***, 0x42C);
    if (temp_r1_5 != NULL) {
        func_080D30CC(temp_r1_5, 3, (i32)M2C_FIELD(*temp_r1_5, void **, 8));
    }
    temp_r1_6 = M2C_FIELD(obj, void ***, 0x428);
    if (temp_r1_6 != NULL) {
        func_080D30CC(temp_r1_6, 3, (i32)M2C_FIELD(*temp_r1_6, void **, 8));
    }
    temp_r1_7 = M2C_FIELD(obj, void ***, 0x424);
    if (temp_r1_7 != NULL) {
        func_080D30CC(temp_r1_7, 3, (i32)M2C_FIELD(*temp_r1_7, void **, 8));
    }
    temp_r1_8 = M2C_FIELD(obj, void ***, 0x420);
    if (temp_r1_8 != NULL) {
        func_080D30CC(temp_r1_8, 3, (i32)M2C_FIELD(*temp_r1_8, void **, 8));
    }
    temp_r1_9 = M2C_FIELD(obj, void ***, 0x41C);
    if (temp_r1_9 != NULL) {
        func_080D30CC(temp_r1_9, 3, (i32)M2C_FIELD(*temp_r1_9, void **, 8));
    }
    temp_r0_8 = M2C_FIELD(obj, i32 *, 0x418);
    if (temp_r0_8 != 0) {
        func_08050A98(temp_r0_8, 3);
    }
    SceneContext_Destroy(obj, flags);
}
