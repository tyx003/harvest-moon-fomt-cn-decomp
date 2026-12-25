/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
// ===========================================================================
// IntroScene_InitGraphics @ 0x08000F5C —— 156 字节 / 67 条指令   [MATCH 逐字节]
//
// IntroScene 的「装载阶段图形初始化」（StepLoad 0x08000E1C 第一步调用）。
//
// 骨架（ROM 顺序）：
//   1) DMA 填 VRAM 0x06007FE0, 0x20 字节 = 0
//   2) DMA 填 VRAM 0x0600F800, 0x800 字节 = 0xFFFFFFFF（半字 0xFFFF = 白）
//   3) Unpack(0x084D4DDC -> 0x06000000)      LZ 解压 0xC00 字节（BG 图块）
//   4) DMA 拷 0x084D529C -> 0x05000000, 0x20 字节（16 色调色板）
//   5) Unpack(0x084D52BC -> 0x0600F800)      LZ 解压 0x500 字节（BG map）
//   6) 4 次写 ctx->[0]+0x34 的 u16 影子寄存器：
//        +0x00 (DISPCNT)  = 0x0840
//        +0x0E (BG1VOFS)  = 0x1F43
//        +0x1C (BG2PA)    = 0
//        +0x1E (BG2PB)    = 0
//
// ⚠ 尾段四组的「作用域」不能合并（每组各自声明 p / pv），否则 agbcc 会把
//   func_08008920 的返回值多拷一次（4 × `adds r2, r0, #0` = 8 字节）。
//
// ⚠ 三个图形数据的地址写 ROM 字面值：ELF 里的 gUnk_0874E648/EB40/EB60 是
//   0x0874DAE8/0x0874DFE0/0x0874E000，与 ROM（0x084D4DDC/0x084D529C/0x084D52BC）
//   不同，用符号会写错池字。
// ===========================================================================
#include "prelude.h"
#include "gbaio.h"

// --- 被调函数 ---------------------------------------------------------------
EC void DmaTransfer_FillMemoryDma3(u32 value, void * dst, u32 len);   // 0x08008EC0 DMA 填充
EC void DmaTransfer_CopyMemoryDma3(void * src, void * dst, u32 len);  // 0x08008E6C DMA 拷贝
EC void Unpack(void * src, void * dst);                  // 0x080D07E4 LZ 解压
EC u16 * SceneContext_GetDisplayRegs(void * ctx);                      // 0x08008920 = *(u32 *)ctx + 0x34

#define GFX_TILES   ((void *)0x084D4DDC)
#define GFX_PALETTE ((void *)0x084D529C)
#define GFX_MAP     ((void *)0x084D52BC)

EC void IntroScene_InitGraphics(void * ctx) asm("func_08000F5C");
EC void IntroScene_InitGraphics(void * ctx)
{
    u16 v;      // 只作写寄存器的中转值，必须落栈（ROM 里是 sp+0 的 strh）
    u16 zero;   // ROM 的 `movs r4,#0` 出现在第 1 组两条 strh 之间

    DmaTransfer_FillMemoryDma3(0, (void *)(MEM_VRAM + 0x7FE0), 0x20);
    DmaTransfer_FillMemoryDma3(0xFFFFFFFF, (void *)(MEM_VRAM + 0xF800), 0x800);
    Unpack(GFX_TILES, (void *)MEM_VRAM);
    DmaTransfer_CopyMemoryDma3(GFX_PALETTE, (void *)MEM_PALETTE, 0x20);
    Unpack(GFX_MAP, (void *)(MEM_VRAM + 0xF800));

    {
        u16 * pv;
        u16 * lcd;

        lcd = SceneContext_GetDisplayRegs(ctx);
        pv = &v;
        *pv = 0x840;
        zero = 0;
        lcd[0] = *pv;
    }
    {
        u16 * pv;
        u16 * lcd;

        lcd = SceneContext_GetDisplayRegs(ctx);
        pv = &v;
        *pv = 0x1F43;
        lcd[7] = *pv;
    }
    {
        u16 * pv;
        u16 * lcd;

        lcd = SceneContext_GetDisplayRegs(ctx);
        pv = &v;
        *pv = zero;
        lcd[14] = *pv;
    }
    {
        u16 * pv;
        u16 * lcd;

        lcd = SceneContext_GetDisplayRegs(ctx);
        pv = &v;
        *pv = zero;
        lcd[15] = *pv;
    }
}
