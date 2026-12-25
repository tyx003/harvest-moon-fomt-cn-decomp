/* HMcn semantic names: generated ABI aliases */
#define IntrusiveTaskList_NodeDestroy func_080098B4
#define IntrusiveTaskList_Destroy func_080098E4
#define IntrusiveTaskList_Clear func_0800998C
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

extern u32 D_080E5C00[];
M2C_UNK IntrusiveTaskList_NodeDestroy(void *, i32);                  /* extern */
M2C_UNK IntrusiveTaskList_Clear(void *);                       /* extern */

void IntrusiveTaskList_Destroy(void *arg0, i32 arg1) {
    M2C_FIELD(arg0, i32 *, 8) = (i32)D_080E5C00;
    IntrusiveTaskList_Clear(arg0);
    IntrusiveTaskList_NodeDestroy(arg0 + 0x10, 2);
    IntrusiveTaskList_NodeDestroy(arg0, arg1);
}
