#include "prelude.h"

// ============================================================================
// 存档（SRAM）底层代理 —— 反编译自 cn_src/sram_proxy_2_cn.s
// ROM 区间 0x0800063C..0x080007EC，共 432 字节。
//
// 这是 sram_proxy_1.cc 下面的一层：sram_proxy_1 用 SaveSlot_* 操作"槽"，
// 本文件直接和 SRAM 芯片打交道（映射在 0x0E000000，32 KiB）。
//
//   0x0800063C  SaveSram_Nop         空函数（占位）
//   0x08000640  SaveSram_Init        首次调用清访问错误字，返回传入的 handle
//   0x08000664  SaveSram_Erase       整片填 0xFF（冻结块，ELF 无符号）
//   0x080006A4  SaveSram_Write       写 SRAM；失败把 0x100 记为错误位
//   0x080006E4  SaveSram_Read        读 SRAM
//   0x08000714  SaveSram_SetHandler  按 handle 的 mode 注册中断处理函数（冻结块）
//   0x08000728  SaveSram_SetStatus   把状态位或进访问错误字
//
// 底层的 SRAM 搬运/中断注册（在 asm/code_lib_sram.s 里）：
//   0x080D308C  copy to SRAM   (src, dst, size)，返回非 0 = 失败
//   0x080D2F54  copy from SRAM (src, dst, size)
//   0x080D07C4  irqSet         (irq, handler)
//
// 注意：0x08000664 与 0x08000714 在原 asm 里是没有符号的 .byte 冻结块，
//       这里按行为还原（符号名是新增的，不影响 ROM 字节）。
// ============================================================================

extern "C"
{
extern u16 gSramAccessError; // 访问错误字（0x03000400）
extern u8 gUnk_03000402;     // 初始化标志字节（0x03000402）

u32 func_080D308C(const void * src, u32 dst, u32 size); // copy to SRAM
void func_080D2F54(u32 src, void * dst, u32 size);      // copy from SRAM
u32 func_080D07C4(u32 irq, u32 fn);                     // irqSet

// 下面的函数用可读名字书写，但符号名必须保持原样（其它文件按 func_xxxxxxxx 调用）
void SaveSram_Nop(void) asm("func_0800063C");
u8 * SaveSram_Init(u8 * save) asm("func_08000640");
bool SaveSram_Erase(u8 * save) asm("func_08000664");
bool SaveSram_Write(u8 * save, u32 offset, const void * src, u32 size) asm("func_080006A4");
bool SaveSram_Read(u8 * save, void * dst, u32 offset, u32 size) asm("func_080006E4");
u32 SaveSram_SetHandler(u8 * save, u32 fn) asm("func_08000714");
void SaveSram_SetStatus(u8 * save, u16 status) asm("func_08000728");
}

// ----------------------------------------------------------------------------
// 空函数（ROM 里只有一条 bx lr）。
// ----------------------------------------------------------------------------
void SaveSram_Nop(void)
{
}

// ----------------------------------------------------------------------------
// 初始化：只在第一次调用时置位标志字节，并清掉访问错误字。
// 返回传入的 handle（调用方拿它继续传给读写函数）。
// ----------------------------------------------------------------------------
u8 * SaveSram_Init(u8 * save)
{
    if (gUnk_03000402 == 0)
    {
        gUnk_03000402 = 1;
        gSramAccessError = 0;
    }

    return save;
}

// ----------------------------------------------------------------------------
// 擦除：整片 SRAM（0x8000 字节）按 8 字节一块填 0xFF。
// 缓冲区用 `|= 0xFF` 逐字节置满（ROM 里就是 ldrb/orrs/strb 的形态）。
// size 必须是局部变量，否则 0x8000 会被折成常量池里的 0x7FFF。
// ----------------------------------------------------------------------------
bool SaveSram_Erase(u8 * save)
{
    u8 buffer[8];

    for (u8 i = 0; i < 8; i++)
        buffer[i] |= 0xFF;

    u32 offset = 0;
    u32 size = 0x8000;

    for (; offset < size; offset += 8)
        SaveSram_Write(save, offset, buffer, 8);

    return true;
}

// ----------------------------------------------------------------------------
// 写：清错误字 → size 为 0 直接失败 → 调 copy-to。
// 底层返回非 0 表示失败：置 0x100 错误位（经 SaveSram_SetStatus）并返回 false。
// ----------------------------------------------------------------------------
bool SaveSram_Write(u8 * save, u32 offset, const void * src, u32 size)
{
    gSramAccessError = 0;

    if (size == 0)
        return false;

    bool ok = true;

    if (func_080D308C(src, 0x0E000000 | offset, size) != 0)
    {
        SaveSram_SetStatus(save, 0x100);
        ok = false;
    }

    return ok;
}

// ----------------------------------------------------------------------------
// 读：清错误字 → size 为 0 直接失败 → 调 copy-from。
// （copy-from 没有返回值可查，成功时直接返回 true。）
// ----------------------------------------------------------------------------
bool SaveSram_Read(u8 * save, void * dst, u32 offset, u32 size)
{
    gSramAccessError = 0;

    if (size == 0)
        return false;

    func_080D2F54(0x0E000000 | offset, dst, size);
    return true;
}

// ----------------------------------------------------------------------------
// 按 handle 的 mode 字节（+4，低 2 位）选中断处理槽位：槽号 = (mode & 3) + 3。
// 返回值就是被注册函数的返回值（ROM 尾声是 pop {r1}; bx r1）。
// ----------------------------------------------------------------------------
u32 SaveSram_SetHandler(u8 * save, u32 fn)
{
    u32 mode = save[4];

    return func_080D07C4((mode & 3) + 3, fn);
}

// ----------------------------------------------------------------------------
// 把状态位或进访问错误字，只接受 10 个已知的位：
//   1 / 2 / 4 / 8 / 0x10 / 0x20 / 0x40 / 0x80  各自 `|= 常量`
//   0x100 / 0x200 共用一个块、`|= status`（ROM 里就是这样，别改成常量）
// ⚠ case 的书写顺序必须照 ROM 的块序：1, 2, 0x100/0x200, 4, 0x20, 8, 0x10,
//   0x40, 0x80 —— 否则 case 体排列与分派树偏移全部对不上。
// ----------------------------------------------------------------------------
void SaveSram_SetStatus(u8 * save, u16 status)
{
    (void)save;

    switch (status)
    {
    case 1:
        gSramAccessError |= 1;
        break;
    case 2:
        gSramAccessError |= 2;
        break;
    case 0x100:
    case 0x200:
        gSramAccessError |= status;
        break;
    case 4:
        gSramAccessError |= 4;
        break;
    case 0x20:
        gSramAccessError |= 0x20;
        break;
    case 8:
        gSramAccessError |= 8;
        break;
    case 0x10:
        gSramAccessError |= 0x10;
        break;
    case 0x40:
        gSramAccessError |= 0x40;
        break;
    case 0x80:
        gSramAccessError |= 0x80;
        break;
    }
}
