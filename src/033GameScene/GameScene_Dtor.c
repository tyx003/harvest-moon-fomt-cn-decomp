/* HMcn semantic names: generated ABI aliases */
#define GameScene_Dtor sub_0801016C
// 0x8010138 + 0x48  —— 场景对象析构（美版 0x0801016C）
// 移植自美版 harvest-moon-fomt-decomp: sub_0801016C.c（美版地址 = CN + 0x34）
// 改动：common.h -> prelude.h、s32/s16/s8 -> i32/i16/i8、
//       美版调用符号 -> 中文版地址（见文件内注释）、数据指针 0x080E5C44 -> 0x080E5038。

#include "prelude.h"
#include "gbaio.h"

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

M2C_UNK func_080007EC(void *, i32);                  /* extern */
M2C_UNK func_0803EB3C(void *, i32);                  /* extern */
M2C_UNK func_080D3C38b(i32, i32);                     /* extern */
M2C_UNK func_080D761C(void *, i32);                  /* extern */

void GameScene_Dtor(void *arg0, i32 arg1) {
    i32 temp_r0;

    M2C_FIELD(arg0, i32 *, 0) = 0x080E5038;
    *(i32 *)(MEM_IWRAM + 0x40C) = 0;
    func_080D761C(arg0 + 0x378, 2);
    func_0803EB3C(arg0 + 8, 2);
    temp_r0 = M2C_FIELD(arg0, i32 *, 4);
    if (temp_r0 != 0) {
        func_080D3C38b(temp_r0, 3);
    }
    func_080007EC(arg0, arg1);
}
