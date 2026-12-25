/* HMcn semantic names: generated ABI aliases */
#define GameScene_CtorLoad sub_080101B4
// 0x8010180 + 0xC8  —— （美版 0x080101B4）
// 移植自美版 harvest-moon-fomt-decomp: sub_080101B4.c（美版地址 = CN + 0x34）
// 改动：common.h -> prelude.h、s32/s16/s8 -> i32/i16/i8、
//       美版调用符号 -> 中文版地址（见文件内注释）、数据指针 0x080E5C44 -> 0x080E5038。

#include "prelude.h"
#include "gbaio.h"

void *func_0803F478(void *arg0, i32 arg1);
void *func_080D3884(u8 *p);
void func_080D3C38b(void *p, i32 flags);
typedef struct { u16 a:10; u8 b:6; u16 c:10; u8 d:6; u16 e:10; } Bits417C;
typedef struct { u8 f:2; u8 x:6; u8 y; u16 a:10; u8 b:6; u16 c:10; u8 d:6; u16 e:10; } Obj417C;
Obj417C *func_080D38E8(Obj417C *o);

typedef struct { u16 a:5; u16 b:6; u16 c:5; } Unk374;

void *GameScene_CtorLoad(u8 *obj, u32 *arg1) {
    u32 v;
    u8 *p;
    i32 i;

    *(u32 *)obj = 0x080E5038;
    v = *arg1;
    *arg1 = 0;
    *(u32 *)(obj + 4) = v;
    func_0803F478(obj + 8, v);
    *(u8 *)(obj + 0x364) = 0;
    {
        u8 *q = obj + 0x36C;
        *q = 0;
        *(u32 *)(q + 4) = 0x1D;
    }
    ((Unk374 *)(obj + 0x374))->a = 6;
    ((Unk374 *)(obj + 0x374))->b = 0;
    *(u32 *)(obj + 0x378) = 0;
    *(u32 *)(obj + 0x38C) = 0;
    *(u32 *)(obj + 0x4D0) = 0;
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
    if (*arg1 != 0)
        func_080D3C38b((u8 *)*arg1, 3);
    return obj;
}
