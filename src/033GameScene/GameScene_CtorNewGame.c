/* HMcn semantic names: generated ABI aliases */
#define GameState_Construct func_08010338
#define GameScene_CtorNewGame sub_0801027C
// 0x8010248 + 0xE0  —— （美版 0x0801027C）
// 移植自美版 harvest-moon-fomt-decomp: sub_0801027C.c（美版地址 = CN + 0x34）
// 改动：common.h -> prelude.h、s32/s16/s8 -> i32/i16/i8、
//       美版调用符号 -> 中文版地址（见文件内注释）、数据指针 0x080E5C44 -> 0x080E5038。

#include "prelude.h"
#include "gbaio.h"

void *func_0803F478(void *arg0, i32 arg1);
typedef struct { u8 f:2; u8 x:6; u8 y; u16 a:10; u8 b:6; u16 c:10; u8 d:6; u16 e:10; } Obj417C;
Obj417C *func_080D38E8(Obj417C *o);
void *func_080D3884(u8 *p);
i32 func_080005D4(i32 arg0);
i32 GameState_Construct(i32 arg0, i32 arg1, i32 arg2, i32 arg3, i32 arg4);
typedef struct { u16 a:5; u16 b:6; u16 c:5; } Unk374;

void *GameScene_CtorNewGame(u8 *obj, i32 arg1, i32 arg2, i32 arg3, i32 arg4) {
    u8 *p;
    i32 i;
    i32 v;
    i32 z;

    *(u32 *)obj = 0x080E5038;
    v = GameState_Construct(func_080005D4(0x34F4), arg1, arg2, arg3, arg4);
    *(u32 *)(obj + 4) = v;
    func_0803F478(obj + 8, v);
    {
        u8 *t = obj + 0x364;
        z = 0;
        *t = 1;
    }
    *(u32 *)(obj + 0x368) = 0xAB;
    {
        u8 *q = obj + 0x36C;
        *q = z;
        *(u32 *)(q + 4) = 0x1D;
    }
    ((Unk374 *)(obj + 0x374))->a = 6;
    ((Unk374 *)(obj + 0x374))->b = 0;
    *(u32 *)(obj + 0x378) = z;
    *(u32 *)(obj + 0x38C) = z;
    *(u32 *)(obj + 0x4D0) = z;
    p = obj + 0x4DC;
    i = 5;
    do {
        func_080D38E8((Obj417C *)p);
        p += 0xC;
        i--;
    } while (i != -1);
    p = obj + 0x524;
    i = 3;
    do {
        func_080D3884(p);
        p += 0xC;
        i--;
    } while (i != -1);
    *(u32 *)(MEM_IWRAM + 0x40C) = (u32)obj;
    return obj;
}
