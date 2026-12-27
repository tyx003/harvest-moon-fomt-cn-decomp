#define SavedActorVtable57DC_DestroyAndSaveLocation func_08022184
#include "prelude.h"
#undef EC
void SavedActorVtable57DC_DestroyAndSaveLocation(void *object, i32 flags);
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
M2C_UNK func_08031F04(M2C_UNK *, void *);            /* extern */
M2C_UNK func_0809AB5C(i32, M2C_UNK *);               /* extern */
M2C_UNK func_080D30CC(void *, i32, i32);             /* extern */

void SavedActorVtable57DC_DestroyAndSaveLocation(void *arg0, i32 arg1) {
    M2C_UNK sp0[2];
    i32 temp_r4;
    void *temp_r1;

    M2C_FIELD(arg0, i32 *, 0x14) = 0x080E57DC;
    temp_r4 = M2C_FIELD(arg0, i32 *, 0x34);
    func_08031F04(sp0, arg0);
    func_0809AB5C(temp_r4, sp0);
    M2C_FIELD(arg0, i32 *, 0x14) = 0x080E5690;
    temp_r1 = M2C_FIELD(arg0, void **, 0x10);
    if (temp_r1 != NULL) {
        func_080D30CC(temp_r1, 3, M2C_FIELD(M2C_FIELD(temp_r1, void **, 4), i32 *, 8));
    }
    if (1 & arg1) {
        func_08000608(arg0);
    }
}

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

M2C_UNK func_0801FDCC(void *, i32, M2C_UNK *, i32);  /* extern */
M2C_UNK func_08022648(void *, i32, u8);              /* extern */
i32 func_080226E4(void *);                           /* extern */


void *func_0802213C(void *arg0, i32 arg1, i32 arg2);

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

i32 func_080005D4(i32);                              /* extern */
void *func_0802203C(i32, void *, i32);               /* extern */
M2C_UNK func_0805E5A4(void *, i32);                  /* extern */
i32 func_0809B648(i32);                              /* extern */

void *func_080220DC(void *arg0);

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
M2C_UNK func_0809ADE8(i32);                          /* extern */
i32 func_0809B648(i32);                               /* extern */
M2C_UNK func_0809B65C(i32, i32 *);                   /* extern */

void func_08021C74(void *arg0);
