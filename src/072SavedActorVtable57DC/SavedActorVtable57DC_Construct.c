#define SavedActorVtable57DC_Construct func_0802213C
#include "prelude.h"
/* ABI: func_0809AB4C is an absolute/C++/asm alias; keep the original implicit-int call ABI. */
extern i32 func_0809AB4C();
#undef EC
void *SavedActorVtable57DC_Construct(void *object, i32 arg1, i32 position);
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

void func_08022184(void *arg0, i32 arg1);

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


void *SavedActorVtable57DC_Construct(void *arg0, i32 arg1, i32 arg2) {
    M2C_UNK sp0[2];

    func_0809AB4C(sp0, arg2);
    func_0801FDCC(arg0, arg1, sp0, 0x720);
    M2C_FIELD(arg0, i32 *, 0x14) = 0x080E57DC;
    M2C_FIELD(arg0, i32 *, 0x34) = arg2;
    func_08022648(arg0, func_080226E4(arg0), M2C_FIELD(arg0, u8 *, 0x20));
    return arg0;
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
