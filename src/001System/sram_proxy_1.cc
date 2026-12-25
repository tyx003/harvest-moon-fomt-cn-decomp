#include "prelude.h"

#include <string.h>

// ============================================================================
// 存档（SRAM）管理 —— 反编译自 asm/sram_proxy_1.s（0x080002E0..0x080004C4，484 字节）
//
// 存档结构（每个槽位 0x3FEC 字节，前面另有 0x28 字节头）：
//
//   +0x00  0x20 字节 魔数（与 gSaveMagic 比对，用来判断"这个槽有没有存过档"）
//   +0x20  4 字节    标志字（目前只用到低 2 位）
//   +0x24  4 字节    计数字段（校验要求 <= 1）
//   +0x28  ...       槽位数据
//
// gSramAccessError 是 SRAM 访问的错误标志：任何读写之后只要它非 0，就说明
// 硬件访问失败，后续操作必须放弃。
// ============================================================================

extern "C"
{
extern u16 gSramAccessError;    // SRAM 访问错误标志
extern u8 gSaveMagic[];   // 存档头魔数（0x20 字节）

// 底层 SRAM 读写（在 src/sram_proxy_2.cc 里实现）
bool func_080006E4(u8 * save, void * dst, u32 offset, u32 size);       // 读
bool func_080006A4(u8 * save, u32 offset, const void * src, u32 size); // 写

// 下面的函数用可读名字书写，但符号名必须保持原样（其它文件按 func_xxxxxxxx 调用）
bool SaveSlot_Validate(u8 * save) asm("func_080002E0");
void SaveSlot_InitHeader(u8 * save) asm("func_08000358");
u32 SaveSlot_GetFlags(u8 * save) asm("func_080003A0");
u32 SaveSlot_GetOffset(u32 unused, u32 index) asm("func_080003DC");
void SaveSlot_SetFlag(u8 * save, u32 bit) asm("func_080003E8");
void SaveSlot_ClearFlag(u8 * save, u32 bit) asm("func_0800042C");
void SaveSlot_SetCount(u8 * save, u32 value) asm("func_08000470");
u32 SaveSlot_GetCount(u8 * save) asm("func_08000488");
}

// ----------------------------------------------------------------------------
// 校验存档是否有效。
// 依次读魔数、标志字、计数字段，每次读写后都要检查 SRAM 错误标志。
// 三项检查：魔数匹配、标志字只用低 2 位、计数 <= 1。
// ----------------------------------------------------------------------------
bool SaveSlot_Validate(u8 * save)
{
    u8 magic[0x20];
    u32 flags;
    u32 count;
    bool ok;

    func_080006E4(save, magic, 0x00, 0x20);
    if (gSramAccessError != 0)
        return false;

    flags = 0;
    func_080006E4(save, &flags, 0x20, 4);
    if (gSramAccessError != 0)
        return false;

    count = 0;
    func_080006E4(save, &count, 0x24, 4);
    if (gSramAccessError != 0)
        return false;

    ok = false;
    if (memcmp(magic, gSaveMagic, 0x20) == 0
        && (flags & 3) == flags
        && count <= 1)
        ok = true;

    return ok;
}

// ----------------------------------------------------------------------------
// 把存档头恢复成初始状态：写入魔数，标志字和计数字段清零。
// ----------------------------------------------------------------------------
void SaveSlot_InitHeader(u8 * save)
{
    func_080006A4(save, 0x00, gSaveMagic, 0x20);
    if (gSramAccessError != 0)
        return;

    u32 zero = 0;

    func_080006A4(save, 0x20, &zero, 4);
    if (gSramAccessError != 0)
        return;

    func_080006A4(save, 0x24, &zero, 4);
}

// ----------------------------------------------------------------------------
// 先校验，通过则返回标志字；失败返回 0。
// ----------------------------------------------------------------------------
u32 SaveSlot_GetFlags(u8 * save)
{
    u32 flags;

    if (!SaveSlot_Validate(save))
        return 0;

    flags = 0;
    func_080006E4(save, &flags, 0x20, 4);
    if (gSramAccessError != 0)
        return 0;

    return flags;
}

// ----------------------------------------------------------------------------
// 第 index 个存档槽的字节偏移：每槽 0x3FEC 字节，前面留 0x28 字节头。
// 第一个参数未使用（保留以便与调用方签名一致）。
// ----------------------------------------------------------------------------
u32 SaveSlot_GetOffset(u32 unused, u32 index)
{
    u32 slotSize = 0x3FEC;

    return index * slotSize + 0x28;
}

// ----------------------------------------------------------------------------
// 标志字置位：flags |= 1 << bit。
// ----------------------------------------------------------------------------
void SaveSlot_SetFlag(u8 * save, u32 bit)
{
    u32 flags;

    flags = 0;
    func_080006E4(save, &flags, 0x20, 4);
    if (gSramAccessError != 0)
        return;

    flags |= 1 << bit;
    func_080006A4(save, 0x20, &flags, 4);
}

// ----------------------------------------------------------------------------
// 标志字清位：flags &= ~(1 << bit)。
// ----------------------------------------------------------------------------
void SaveSlot_ClearFlag(u8 * save, u32 bit)
{
    u32 flags;

    flags = 0;
    func_080006E4(save, &flags, 0x20, 4);
    if (gSramAccessError != 0)
        return;

    flags &= ~(1 << bit);
    func_080006A4(save, 0x20, &flags, 4);
}

// ----------------------------------------------------------------------------
// 写计数字段（偏移 0x24）。
// ----------------------------------------------------------------------------
void SaveSlot_SetCount(u8 * save, u32 value)
{
    func_080006A4(save, 0x24, &value, 4);
}

// ----------------------------------------------------------------------------
// 先校验，通过则返回计数字段；失败返回 0。
// ----------------------------------------------------------------------------
u32 SaveSlot_GetCount(u8 * save)
{
    u32 count;

    if (!SaveSlot_Validate(save))
        return 0;

    count = 0;
    func_080006E4(save, &count, 0x24, 4);
    if (gSramAccessError != 0)
        return 0;

    return count;
}
