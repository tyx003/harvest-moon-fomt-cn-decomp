#include "prelude.h"
#include "gbaio.h"
#include "gbasvc.h"

// 反编译自 recon/fomt_cn/cn_src/interrupt_cn.s：0x080004C4..0x080005A8（916 字节）
//
// 中断子系统。符号名用 asm() 标签保留 func_080XXXXX，供 asm/ 与 main.cc 继续调用。

extern "C"
{
extern u32 func_03000958[];
extern u32 func_03000A1C[];

void IrqSetHandler(u32 irq, u32 fn) asm("func_080D07C4");
u16 IrqSetHandler2(u32 irq, u16 fn) asm("func_080D07D4");
void SoundIntrSet(u32 a, u16 b) asm("func_080D2F0C");
u32 AllocWord(void) asm("func_080005D4");
void FreeWord(void) asm("func_08000608");
}

u16 IrqDisableMask(u16 mask) asm("func_08000528");
u16 IntrCallHigh(u32 mask) asm("func_080004F4");
u16 IrqAcknowledge(u16 mask) asm("func_0800050C");
u16 IrqSetHandler3(u32 a, u16 b) asm("func_08000540");
void IrqSetIme(u16 a) asm("func_08000556");

// 0x080004C4 —— 中断初始化：屏蔽全部、设向量表、清掉 14 个 IRQ 槽
void InterruptInit(void) asm("func_080004C4");
void InterruptInit(void)
{
    IrqDisableMask(0xFFFF);
    *(u32 *)(MEM_IWRAM + 0x7FFC) = (u32)func_03000958;

    for (u32 i = 0; i <= 0xD; i++)
        IrqSetHandler(i, 0);
}

// 0x080004F4 —— 调 IWRAM 里的中断调度器（掩码在**高半字**）
u16 IntrCallHigh(u32 mask)
{
    return ((u16 (*)(u32))(MEM_IWRAM + 0xA1C))(mask << 16);
}

// 0x0800050C —— 确认（清除）中断标志，再走调度器
u16 IrqAcknowledge(u16 mask)
{
    REG_IF = mask;      // REG_IF
    return IntrCallHigh(mask);
}

// 0x08000528 —— 按掩码屏蔽中断（软复位前传 0xFFFF）
u16 IrqDisableMask(u16 mask)
{
    return ((u16 (*)(u16))(MEM_IWRAM + 0xA1C))(mask);
}

u16 IrqSetHandler3(u32 a, u16 b)
{
    return IrqSetHandler2(a, b);
}

void IrqSetIme(u16 a)
{
    SoundIntrSet(0, a);
}

void WaitForInterrupt(u16 mask) asm("func_08000568");
void WaitForInterrupt(u16 mask)
{
    IntrWait(TRUE, mask);
}

u32 ReturnSecond1(u32 a, u32 b) asm("func_0800057C");
u32 ReturnSecond1(u32 a, u32 b)
{
    return b;
}

u32 ReturnSecond2(u32 a, u32 b) asm("func_08000580");
u32 ReturnSecond2(u32 a, u32 b)
{
    return b;
}

u32 AllocWrap(void) asm("func_08000584");
u32 AllocWrap(void)
{
    return AllocWord();
}

void FreeWrap(void) asm("func_08000590");
void FreeWrap(void)
{
    FreeWord();
}
