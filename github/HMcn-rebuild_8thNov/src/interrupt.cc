#include "prelude.h"
#include "gbasvc.h"

// 反编译自 recon/fomt_cn/cn_src/interrupt_cn.s（0x080004C4..0x080005A8，216 字节）

extern "C"
{
extern u32 func_03000958[];
extern u32 func_03000A1C[];

void func_080D07C4(u32 a, u32 b);
u16 func_080D07D4(u32 a, u16 b);
void func_080D2F0C(u32 a, u16 b);
u32 func_080005D4(void);
void func_08000608(void);
}

u16 func_08000528(u16 a);
u16 func_080004F4(u16 a);
u16 func_0800050C(u16 a);
u16 func_08000540(u32 a, u16 b);
void func_08000568(u16 a);

void func_080004C4(void)
{
    func_08000528(0xFFFF);
    *(u32 *)0x03007FFC = (u32)func_03000958;

    for (u32 i = 0; i <= 0xD; i++)
        func_080D07C4(i, 0);
}

u16 func_080004F4(u16 a)
{
    return ((u16 (*)(u32))0x03000A1C)((u32)a << 16);
}

u16 func_0800050C(u16 a)
{
    *(u16 *)0x04000202 = a;
    return func_080004F4(a);
}

u16 func_08000528(u16 a)
{
    return ((u16 (*)(u16))0x03000A1C)(a);
}

u16 func_08000540(u32 a, u16 b)
{
    return func_080D07D4(a, b);
}

void func_08000556(u16 a)
{
    func_080D2F0C(0, a);
}

void func_08000568(u16 a)
{
    IntrWait(TRUE, a);
}

u32 func_0800057C(u32 a, u32 b)
{
    return b;
}

u32 func_08000580(u32 a, u32 b)
{
    return b;
}

u32 func_08000584(void)
{
    return func_080005D4();
}

void func_08000590(void)
{
    func_08000608();
}
