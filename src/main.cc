#include "prelude.h"
#include "gbasvc.h"
#include "gbaio.h"

// 反编译自 asm/main.s：0x0800018C..0x080002E0（340 字节）
//   AgbMain          @ 0x0800018C..0x08000228  (156 B)  游戏主函数
//   SoftResetHandler @ 0x08000240..0x080002C4  (132 B)  软复位处理
//
// 被调函数的符号名用 asm() 标签保留 func_080XXXXX；这里一律用语义名。

extern "C"
{
// --- 中断（定义在 src/interrupt.cc）-------------------------------------
void InterruptInit(void) asm("func_080004C4");
void IrqSetHandler(u32 irq, u32 fn) asm("func_080D07C4");
u16 IrqAcknowledge(u16 mask) asm("func_0800050C");
u16 IrqDisableMask(u16 mask) asm("func_08000528");

// --- 按键状态对象 -------------------------------------------------------
void KeyState_Init(void * keys) asm("func_08000640");
bool KeyState_IsReady(void * keys) asm("func_080002E0");
void KeyState_InitDefault(void * keys) asm("func_08000358");

// --- 图形 / 主对象 ------------------------------------------------------
void GfxInit(void) asm("func_08008B04");
void MainObj_Construct(void * self) asm("func_08008988");
void MainObj_Shutdown(void * self, u32 mode) asm("func_08008A70");

// --- 场景 ---------------------------------------------------------------
void SceneMain_Run(void * ptr) asm("func_0800082C");
void * IntroScene_Create(void * mem) asm("func_08003718");

// --- IWRAM 里的 VBlank 处理 --------------------------------------------
void VBlankHandler(void) asm("func_03000490");

void * __builtin_new(u32 size);
}

// DMA 通道寄存器：SAD / DAD / COUNT / CTRL，共 0xC 字节，CTRL 在 +0xA
struct DmaChannel
{
    u32 sad;
    u32 dad;
    u16 count;
    u16 ctrl;
};

// 关闭一个 DMA 通道。用宏而非函数：agbcc 不内联 static 函数，
// 末尾第三次读对应 ROM 里那条多余的 ldrh。
#define DMA_STOP(reg) ((reg) = (reg) & 0xC5FF, (reg) = (reg) & 0x7FFF, (reg))

static void SoftResetHandler(void) asm("func_08000240");

// AgbMain 的栈帧（28 字节）。必须是整体结构体：
// 拆开会导致槽位顺序错乱，且 back/self 未被本函数读取会被优化掉。
struct MainCtx
{
    u32 owner;      // +00  主对象本体
    void * keep;    // +04  智能指针（持有任务对象）
    void * zero;    // +08  智能指针（初始为空，结尾释放）
    u32 obj[2];     // +0C  按键状态对象
    void * back;    // +14  指向 zero，供回调回写
    void * self;    // +18  任务对象的第二份引用
};

void AgbMain(void)
{
    MainCtx ctx;
    void * obj;

    // 卡带等待时序：预取使能 + 各段周期
    REG_WAITCNT = 0x4014;

    InterruptInit();
    IrqSetHandler(0xD, (u32)VBlankHandler);   // VBlank → 13 号
    IrqAcknowledge(0x2000);

    KeyState_Init(ctx.obj);
    if (!KeyState_IsReady(ctx.obj))
        KeyState_InitDefault(ctx.obj);

    IrqSetHandler(0xC, (u32)SoftResetHandler); // 软复位 → 12 号
    REG_KEYCNT = 0xC00F;                       // L+R+Select+Start，全按下才触发
    IrqAcknowledge(0x1000);
    GfxInit();

    MainObj_Construct(&ctx.owner);

    obj = IntroScene_Create(__builtin_new(8));
    ctx.back = &ctx.zero;
    ctx.self = obj;
    ctx.zero = nullptr;
    ctx.keep = obj;

    SceneMain_Run(&ctx.keep);

    // ctx.zero->vfunc2(3)：取虚表指针，+8 = 第 3 项，即释放函数
    if (ctx.zero != nullptr)
        ((void (*)(void *, u32)) * (void **)(*(u32 *)ctx.zero + 8))(ctx.zero, 3);

    MainObj_Shutdown(&ctx.owner, 2);
}

static void SoftResetHandler(void)
{
    IrqDisableMask(0xFFFF);
    REG_DISPCNT = 0x80;         // 强制消隐
    *(u8 *)0x04000084 = 0;      // SOUNDCNT_X，字节写

    // 等所有键松开。取反形式才会生成 bics
    while ((~REG_KEYINPUT & 0xF) != 0)
        ;

    // 关 4 个 DMA 通道。必须用基址+偏移+指针递增；
    // 直接写 REG_DMAxCNT_H 会让每个寄存器各自从字面池取址。
    volatile u16 * dma = (volatile u16 *)0x040000B0;

    DMA_STOP(dma[5]);           // DMA0 CTRL
    dma += 6;
    DMA_STOP(dma[5]);           // DMA1 CTRL
    dma += 6;
    DMA_STOP(dma[5]);           // DMA2 CTRL
    {
        // 第 4 个通道 ROM 用独立字面量，而非继续递增
        volatile u16 * dma3 = (volatile u16 *)0x040000D4;
        DMA_STOP(dma3[5]);      // DMA3 CTRL
    }

    SoftReset(0xFF);

    // SoftReset 不返回；省略会导致多出 4 字节收尾代码
    for (;;)
        ;
}
