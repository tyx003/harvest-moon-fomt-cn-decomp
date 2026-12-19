// 0x08003C98 —— 标题菜单文本层构建（cn_fill_011 第 5 函数），中文版
// 来源：美版 src/sub_08003C94.c（美版 0x08003C94，360B；CN 368B +8 待核对）
// 映射：FillMemoryDma3->func_08008EC0, CopyMemoryDma3->func_08008E6C,
//   Fill4bppTiles->func_0804E5C8, sub_0804E904->func_0804E718,
//   D_080E8750->gUnk_080E7B34
#include "prelude.h"
#include "gbaio.h"
#undef EC
#define EC

EC void func_08008EC0(i32 value, void *dest, i32 size);
EC void func_0804E718(u32 size, void *dest, u32 offset, void *lineRowTiles, u8 *text);
EC void func_08008E6C(i32 src, i32 dest, i32 size);
extern u8 gUnk_080E7B34[];
EC void func_0804E5C8(u32 packedSize, void *tileData, u32 arg2);

EC void func_08003C98(void)
{
    int col2Spacing; /* assigned 16, never read: needed for codegen */
    int menuWidth;
    int lineRowTiles;
    typedef struct
    {
        u16 width;
        u16 height;
    } TileSize;
    u32 buf[0xB41];
    TileSize windowSize;
    TileSize col0Size;
    TileSize col1Size;
    TileSize col2Size;
    TileSize *pWin;
    TileSize *pCol0;
    TileSize *pCol1;
    TileSize *pCol2;
    u16 *tileData[1];
    u16 *tilemap;
    u16 *tiles;
    u32 row;
    u32 col;
    u32 tileIndex;
    u32 line;
    u32 lineHeight;
    u32 tableOffset;
    u32 rowBytes;
    void **labels;
    void *text;
    tilemap = (u16 *)(MEM_VRAM + 0xE800);
    func_08008EC0(0, (void *)(MEM_VRAM + 0x7FE0), 0x20);
    func_08008EC0(-1, tilemap, 0x800);
    tileIndex = 0;
    row = 0;
    pWin = &windowSize;
    tileData[0] = (u16 *)(&buf[1]);
    pCol0 = &col0Size;
    pCol1 = &col1Size;
    pCol2 = &col2Size;
    menuWidth = 0x1E;
    while (row < 12)
    {
        col = 0;
        do
        {
            if (1)
            {
            }
            rowBytes = (row++) * 0x40;
        } while (0);
        for (; col < 30; col++)
        {
            *((u16 *)(((((u8 *)tilemap) + 0x40) + rowBytes) + (col * 2))) = tileIndex++;
        }
    }

    { u32 w = 30; struct { u32 height : 16; } dims; u32 h; dims.height = 12; h = dims.height; do { windowSize.width = w; } while (0); pWin->height = h; }
    func_0804E5C8(*((u32 *)(&windowSize)), tileData[0], 0);
    line = 0;
    lineHeight = 0xC;
    tiles = tileData[0];
    tableOffset = 0;
    for (; line < 6; line++)
    {
        labels = (void **)(gUnk_080E7B34 + tableOffset);
        lineRowTiles = line * 16;
        text = labels[0];
        col0Size.width = 0x1E;
        pCol0->height = lineHeight;
        func_0804E718(*((u32 *)(&col0Size)), tiles, 0x10, (void *)lineRowTiles, text);
        text = labels[1];
        col1Size.width = 0x1E;
        pCol1->height = lineHeight;
        func_0804E718(*((u32 *)(&col1Size)), tiles, 0x80, (void *)lineRowTiles, text);
        text = labels[2];
        col2Size.width = menuWidth;
        pCol2->height = lineHeight;
        col2Spacing = 16;
        func_0804E718(*((u32 *)(&col2Size)), tiles, 0xC0, (void *)lineRowTiles, text);
        tableOffset += 0xC;
    }

    func_08008E6C((i32)tileData[0], MEM_VRAM, 0x2D00);
}
