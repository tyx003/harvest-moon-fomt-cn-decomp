#include "prelude.h"
#include "gbaio.h"
#undef EC
extern u8 D_080E79AC[];
extern u8 D_080E79C4[];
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

M2C_UNK func_080004F4();                             /* extern */
M2C_UNK func_08000528(i32);                          /* extern */
M2C_UNK func_08000608(void *);                       /* extern */
M2C_UNK func_080D07C4(i32, i32);                     /* extern */

void func_080E4C10(void *arg0, i32 arg1) {
    M2C_FIELD(arg0, i32 *, 0x14) = (i32)(D_080E79AC);
    func_08000528(4);
    func_080D07C4(2, M2C_FIELD(arg0, i32 *, 0x10));
    M2C_FIELD(arg0, i32 *, 0xC) = (i32)(D_080E79C4);
    *(i32 *)(MEM_IWRAM + 0x414) = M2C_FIELD(arg0, i32 *, 8);
    if (M2C_FIELD(arg0, u16 *, 4) != 0) {
        func_080004F4();
    }
    if (1 & arg1) {
        func_08000608(arg0);
    }
}
