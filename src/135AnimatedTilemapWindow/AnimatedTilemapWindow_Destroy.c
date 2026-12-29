/* HMcn semantic names: generated ABI aliases */
#define IntrusiveTaskList_NodeDestroy func_080098B4
#define IntrusiveTaskList_Destroy func_080098E4
#include "prelude.h"

#define AnimatedTilemapWindow_Destroy func_0803BBE4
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

M2C_UNK func_08000608(void *);                       /* extern */
void IntrusiveTaskList_NodeDestroy(void *, i32);                     /* extern */
M2C_UNK IntrusiveTaskList_Destroy(i32, i32);                     /* extern */

void AnimatedTilemapWindow_Destroy(void *arg0, i32 arg1) {
    void *temp_r4;

    M2C_FIELD(arg0, i32 *, 4) = 0x080E6BB8;
    temp_r4 = M2C_FIELD(arg0, void **, 0);
    if (temp_r4 != NULL) {
        IntrusiveTaskList_NodeDestroy(temp_r4 + 0x44, 2);
        IntrusiveTaskList_NodeDestroy(temp_r4 + 0x2C, 2);
        IntrusiveTaskList_Destroy((i32)temp_r4 + 0x10, 2);
        func_08000608(temp_r4);
    }
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
