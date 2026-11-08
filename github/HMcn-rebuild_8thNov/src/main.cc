#include "prelude.h"
#include "gbasvc.h"
#include "gbaio.h"

// 反编译自 asm/main.s（0x0800018C..0x080002E0，340 字节）
//   AgbMain        @ 0x0800018C..0x08000228  (156 B)  游戏主函数
//   func_08000240  @ 0x08000240..0x080002C4  (132 B)  软复位处理

extern "C"
{
void func_080004C4(void);                   // 中断初始化
void func_080D07C4(u32 irq, u32 fn);        // irqSet
u16 func_0800050C(u16 mask);                // 使能中断
u16 func_08000528(u16 mask);                // 屏蔽中断
void func_08000640(void * keys);            // 按键对象初始化
bool func_080002E0(void * keys);            // 按键对象就绪查询
void func_08000358(void * keys);            // 按键对象补充初始化
void func_08008B04(void);                   // 图形/场景初始化
void func_08008988(void * self);            // 主对象构造
void func_08008A70(void * self, u32 mode);  // 主对象析构
void func_0800082C(void * ptr);             // 智能指针赋值/释放
void * func_08003718(void * mem);           // 对象工厂
void func_03000490(void);                   // VBlank 处理函数（IWRAM）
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

// 关闭一个 DMA 通道。用宏而非函数：agbcc 不内联 static 函数；
// 末尾第三次读对应 ROM 里那条多余的 ldrh。
#define DMA_STOP(reg) ((reg) = (reg) & 0xC5FF, (reg) = (reg) & 0x7FFF, (reg))

static void func_08000240(void);

// AgbMain 的栈帧（28 字节）。必须是整体结构体：
// 拆分会导致槽位顺序错乱，且 back/self 未被本函数读取会被优化掉。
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

    func_080004C4();
    func_080D07C4(0xD, (u32)func_03000490); // VBlank → 13 号
    func_0800050C(0x2000);

    func_08000640(ctx.obj);
    if (!func_080002E0(ctx.obj))
        func_08000358(ctx.obj);

    func_080D07C4(0xC, (u32)func_08000240); // 软复位 → 12 号
    REG_KEYCNT = 0xC00F;                    // L+R+Select+Start，全按下才触发
    func_0800050C(0x1000);
    func_08008B04();

    func_08008988(&ctx.owner);

    obj = func_08003718(__builtin_new(8));
    ctx.back = &ctx.zero;
    ctx.self = obj;
    ctx.zero = nullptr;
    ctx.keep = obj;

    func_0800082C(&ctx.keep);

    // ctx.zero->vfunc2(3)：取虚表指针，+8 = 第 3 项，即释放函数
    if (ctx.zero != nullptr)
        ((void (*)(void *, u32)) * (void **)(*(u32 *)ctx.zero + 8))(ctx.zero, 3);

    func_08008A70(&ctx.owner, 2);
}

static void func_08000240(void)
{
    func_08000528(0xFFFF);
    REG_DISPCNT = 0x80;         // 强制消隐
    *(u8 *)0x04000084 = 0;      // SOUNDCNT_X，字节写

    // 等所有键松开。取反形式才会生成 bics
    while ((~REG_KEYINPUT & 0xF) != 0)
        ;

    // 关 4 个 DMA 通道。必须用基址+偏移+指针递增，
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
