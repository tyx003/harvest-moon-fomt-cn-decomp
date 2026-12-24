/* HMcn semantic names: generated ABI aliases */
#define EntryName_SetupNameEntrySprites func_08006078
#define DmaTransfer_FillMemoryDma3 func_08008EC0
// 0x08006078 —— 名牌登记高亮精灵设置（cn_fill_011 第 39 函数），中文版
// 来源：美版 src/SetupNameEntrySprites.c（US 0x080061D8，404B；CN 400B -4）
// CN OAM 布局按 ROM 精读重建（packed 6 字节条目）：
//   attr0 = {y:8, rot:1, dbl:1, mode:2, mosaic:1, color:1, shape:2}
//   attr1 = {x:10, pad:4, size:2}（size 写 1，US 为 0；无 shape 写，US 有 oamB.shape=2）
//   attr2 = {tile:10, priority:2, palette:4}
// oamA@0x4548, oamB@0x4554（-0xC0）
#include "prelude.h"
#include "gbaio.h"
#undef EC
#define EC

typedef struct {
    u8 y;
    u8 rot : 1, dbl : 1, mode : 2, mosaic : 1, color : 1, shape : 2;
    u16 x : 9, pad : 5, size : 2;
    u16 tile : 10, priority : 2, palette : 4;
} __attribute__((packed)) Oam61;
typedef struct {
    u8 pad[0x4548];
    Oam61 oamA;
    u8 gap[6];
    Oam61 oamB;
} Screen61;

extern "C" {
extern void DmaTransfer_FillMemoryDma3(i32, void *, i32);
}

extern "C" EC void EntryName_SetupNameEntrySprites(u8 *screen, i32 tile)
{
    u32 tileMasked, vramOff;
    u8 word;

    DmaTransfer_FillMemoryDma3(0, screen + 0x4548, 8);
    DmaTransfer_FillMemoryDma3(0, screen + 0x4554, 8);
    ((Screen61 *)screen)->oamA.size = 1;
    ((Screen61 *)screen)->oamB.size = 1;
    ((Screen61 *)screen)->oamA.mode = 1;
    ((Screen61 *)screen)->oamB.mode = 1;
    ((Screen61 *)screen)->oamA.tile = tile;
    tileMasked = (u16)(tile & 1023);
    ((Screen61 *)screen)->oamB.tile = tileMasked;
    ((Screen61 *)screen)->oamA.palette = 4;
    ((Screen61 *)screen)->oamB.palette = 4;
    word = 0;
    do
    {
        vramOff = (tile << 5) + word * 4;
        *(u32 *)((MEM_VRAM + 0x10000) + vramOff + 0) = 0x88888888;
        *(u32 *)((MEM_VRAM + 0x10000) + vramOff + 32) = 0x88888888;
        *(u32 *)((MEM_VRAM + 0x10000) + vramOff + 64) = 0x88888888;
        *(u32 *)((MEM_VRAM + 0x10000) + vramOff + 96) = 0x88888888;
        *(u32 *)((MEM_VRAM + 0x10000) + vramOff + 128) = 0x88888888;
        *(u32 *)((MEM_VRAM + 0x10000) + vramOff + 160) = 0x88888888;
        *(u32 *)((MEM_VRAM + 0x10000) + vramOff + 192) = 0x88888888;
        *(u32 *)((MEM_VRAM + 0x10000) + vramOff + 224) = 0x88888888;
        word++;
    } while (word <= 7);
    *(u16 *)(MEM_PALETTE + 0x290) = 0x27f;
    ((Screen61 *)screen)->oamB.x = 144;
    ((Screen61 *)screen)->oamB.y = 8;
    ((Screen61 *)screen)->oamA.x = 0;
    ((Screen61 *)screen)->oamA.y = 32;
    ((Screen61 *)screen)->oamB.priority = 2;
    ((Screen61 *)screen)->oamA.priority = 2;
}
