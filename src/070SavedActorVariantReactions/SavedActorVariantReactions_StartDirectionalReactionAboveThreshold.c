#define SavedActorVariantReactions_StartDirectionalReactionAboveThreshold func_08021F30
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

M2C_UNK func_08021DDC(void *, i32, u8);              /* extern */
i32 func_08021E68(void *);                           /* extern */
M2C_UNK func_08031F2C(void *);                       /* extern */
M2C_UNK func_0809B678(i32, i32 *);                   /* extern */

void SavedActorVariantReactions_StartDirectionalReactionAboveThreshold(void *arg0, i32 arg1, u32 arg2) {
    i32 sp0;

    if (arg2 > 0x3BU) {
        if (M2C_FIELD(arg0, u8 *, 0x20) != arg1) {
            func_08031F2C(arg0);
        }
        sp0 = (sp0 & 0xFFFF0000) | 0x3C;
        func_0809B678(M2C_FIELD(arg0, i32 *, 0x34), &sp0);
        if (M2C_FIELD(arg0, u8 *, 0x3D) == 0) {
            func_08021DDC(arg0, func_08021E68(arg0), M2C_FIELD(arg0, u8 *, 0x20));
        }
    }
}
