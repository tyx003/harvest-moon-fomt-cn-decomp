#include "prelude.h"
#include "gbasvc.h"
#include "gbaio.h"

// 反编译自 asm/main.s（0x0800018C..0x080002E0，共 340 字节）
//   AgbMain        @ 0x0800018C .. 0x08000228   (156 B)
//   func_08000240  @ 0x08000240 .. 0x080002C4   (132 B，软复位 / L+R+Start+Select)

extern "C"
{
void func_080004C4(void);
void func_080D07C4(u32 a, u32 b);
u16 func_0800050C(u16 a);
u16 func_08000528(u16 a);
void func_08000640(void * p);
bool func_080002E0(void * p);
void func_08000358(void * p);
void func_08008B04(void);
void func_08008988(void * p);
void func_08008A70(void * p, u32 a);
void func_0800082C(void * p);
void * func_08003718(void * p);
void func_03000490(void);
void * __builtin_new(u32 size);
}

struct DmaChannel
{
    u32 sad;
    u32 dad;
    u16 count;
    u16 ctrl;
};


#define DMA_STOP(reg) ((reg) = (reg) & 0xC5FF, (reg) = (reg) & 0x7FFF, (reg))

static void func_08000240(void);

struct MainCtx
{
    u32 owner;
    void * keep;
    void * zero;
    u32 obj[2];
    void * back;
    void * self;
};

void AgbMain(void)
{
    MainCtx ctx;
    void * obj;

    REG_WAITCNT = 0x4014;

    func_080004C4();
    func_080D07C4(0xD, (u32)func_03000490);
    func_0800050C(0x2000);

    func_08000640(ctx.obj);
    if (!func_080002E0(ctx.obj))
        func_08000358(ctx.obj);

    func_080D07C4(0xC, (u32)func_08000240);
    REG_KEYCNT = 0xC00F;
    func_0800050C(0x1000);
    func_08008B04();

    func_08008988(&ctx.owner);

    obj = func_08003718(__builtin_new(8));
    ctx.back = &ctx.zero;
    ctx.self = obj;
    ctx.zero = nullptr;
    ctx.keep = obj;

    func_0800082C(&ctx.keep);

    if (ctx.zero != nullptr)
        ((void (*)(void *, u32)) * (void **)(*(u32 *)ctx.zero + 8))(ctx.zero, 3);

    func_08008A70(&ctx.owner, 2);
}

static void func_08000240(void)
{
    func_08000528(0xFFFF);
    REG_DISPCNT = 0x80;
    *(u8 *)0x04000084 = 0;

    while ((~REG_KEYINPUT & 0xF) != 0)
        ;

    // 关掉 4 个 DMA 通道。
    // 必须写成「基址 0x040000B0 + 偏移 0xA」并让指针按 0xC 递增，
    // 不能直接写 REG_DMA0CNT_H..REG_DMA3CNT_H —— 那样每个寄存器都会各自
    // 从字面池取一次地址，生成的指令序列与 ROM 不符。
    volatile u16 * dma = (volatile u16 *)0x040000B0;

    DMA_STOP(dma[5]);   // DMA0CNT_H @ 0x040000BA
    dma += 6;
    DMA_STOP(dma[5]);   // DMA1CNT_H @ 0x040000C6
    dma += 6;
    DMA_STOP(dma[5]);   // DMA2CNT_H @ 0x040000D2
    {
        // 第 4 个通道 ROM 用的是独立字面量 0x040000D4 + 偏移 0xA
        volatile u16 * dma3 = (volatile u16 *)0x040000D4;
        DMA_STOP(dma3[5]);   // DMA3CNT_H @ 0x040000DE
    }

    SoftReset(0xFF);

    for (;;)
        ;
}

