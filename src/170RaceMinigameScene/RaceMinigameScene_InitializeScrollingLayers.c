/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetDisplayRegs func_08008920
#define DmaTransfer_CopyMemoryDma3 func_08008E6C
#define DmaTransfer_FillMemoryDma3 func_08008EC0
#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

/* Per-layer background state at the tail of the screen object (arg0+0x10CA).
 * The three scroll values are written to the BG1/BG2/BG3 horizontal-scroll
 * register shadows; "drawn" keeps the value already expanded into the tilemap
 * (compared masked with 0xFFF0) and "strip" selects the 4-byte segment of the
 * current 12-byte tile strip (0..2). */
typedef struct {
    u8 padding[0x10CA];
    u16 bg1ScrollX;      /* 0x10CA */
    u16 bg2ScrollX;      /* 0x10CC */
    u16 bg3ScrollX;      /* 0x10CE */
    u16 bg1ScrollDrawn;  /* 0x10D0 */
    u16 bg2ScrollDrawn;  /* 0x10D2 */
    u16 bg3ScrollDrawn;  /* 0x10D4 */
    i16 bg1Strip;        /* 0x10D6 */
    i16 bg2Strip;        /* 0x10D8 */
    i16 bg3Strip;        /* 0x10DA */
} BackgroundScreen;

/* Register-shadow accessor: returns *(i32 *)arg0 + 0x34 (DISPCNT first). */
i32 SceneContext_GetDisplayRegs(void *);
/* DMA3 block copy(src, dst, bytes); func_08008EC0 is the same wrapper with a
 * stack fill value. func_080D07E4 is the Huffman decompressor (src, dst). */
void DmaTransfer_CopyMemoryDma3(void *, void *, i32);
void DmaTransfer_FillMemoryDma3(i32, void *, i32);
void func_080D07E4(void *, void *);

/* Set up the three scrolling background layers: clear the VRAM tile/bg-map
 * regions, decompress the four 32-row tile strips into arg0+0x8CA..+0xEF9 and
 * the BG tiles/palette to VRAM, program the BG control and scroll registers,
 * clear the per-layer scroll state, then expand every strip row into the
 * 30-tile-wide BG1/BG2/BG3 tilemaps (BG2's middle six tiles come from EEA). */
void func_0805A850(void *arg0) {
    volatile u16 shadow;
    i32 bg3Strip, bg2CenterStrip, bg1Strip, nextRow, bg2Strip;
    i32 row2, rowOffset, row, vramBg3, vramBg2, vramBg1, tileX;
    /* clear 32 bytes at the end of tile VRAM, then BG3/BG2/BG1 tilemaps */
    DmaTransfer_FillMemoryDma3(0, (void *)(MEM_VRAM + 0x7FE0), 0x20);
    DmaTransfer_FillMemoryDma3(-1, (void *)(MEM_VRAM + 0xC800), 0x1000);
    DmaTransfer_FillMemoryDma3(-1, (void *)(MEM_VRAM + 0xD800), 0x1000);
    DmaTransfer_FillMemoryDma3(-1, (void *)(MEM_VRAM + 0xE800), 0x1000);
    /* 32x6-tile strips for BG3, BG2 (two variants) and BG1 */
    func_080D07E4((void *)0x084B5284, (u8 *)arg0 + 0x8CA);
    func_080D07E4((void *)0x084B5324, (u8 *)arg0 + 0x9CA);
    func_080D07E4((void *)0x084B5354, (u8 *)arg0 + 0xACA);
    func_080D07E4((void *)0x084B5D64, (u8 *)arg0 + 0xBCA);
    func_080D07E4((void *)0x084B5384, (void *)MEM_VRAM);
    DmaTransfer_CopyMemoryDma3((void *)0x084B5C04, (void *)MEM_PALETTE, 0x200);
    /* DISPCNT, then BG3CNT/BG2CNT/BG1CNT (map bases E800/D800/C800) */
    ((i16 *)SceneContext_GetDisplayRegs(arg0))[0] = (shadow = 0x1E40);
    ((i16 *)SceneContext_GetDisplayRegs(arg0))[7] = (shadow = 0x5943);
    ((i16 *)SceneContext_GetDisplayRegs(arg0))[6] = (shadow = 0x5B42);
    ((i16 *)SceneContext_GetDisplayRegs(arg0))[5] = (shadow = 0x5D41);
    row = 0;
    do {
        tileX = 0;
        row2 = row << 1;
        rowOffset = row << 6;
        nextRow = row + 1;
        bg2CenterStrip = ((row2 + row) << 2) + 0xBCA;
        bg1Strip = ((row2 + row) << 2) + 0xACA;
        vramBg1 = rowOffset + (MEM_VRAM + 0xE800);
        vramBg2 = rowOffset + (MEM_VRAM + 0xD800);
        vramBg3 = rowOffset + (MEM_VRAM + 0xC800);
        bg3Strip = ((row2 + row) << 2) + 0x8CA;
        bg2Strip = ((row2 + row) << 2) + 0x9CA;
do {
        /* replicate one 12-byte (6-tile) strip across the row, every 6 tiles */
        DmaTransfer_CopyMemoryDma3((u8 *)arg0 + bg3Strip, (void *)vramBg3, 0xC);
        if (tileX != 0x12) {
            DmaTransfer_CopyMemoryDma3((u8 *)arg0 + bg2Strip, (void *)vramBg2, 0xC);
        } else {
            DmaTransfer_CopyMemoryDma3((u8 *)arg0 + bg2CenterStrip, (void *)(rowOffset + (MEM_VRAM + 0xD824)), 0xC);
        }
        DmaTransfer_CopyMemoryDma3((u8 *)arg0 + bg1Strip, (void *)vramBg1, 0xC);
        vramBg1 += 0xC;
        vramBg2 += 0xC;
        vramBg3 += 0xC;
        tileX += 6;
        } while (tileX <= 0x1D);
        row = nextRow;
    } while (row <= 0x1F);
{
/* reset scroll state: start at x=0x600 with no cached value/strip offset */
i32 zero=0;
((BackgroundScreen*)arg0)->bg1ScrollX=0x600;
((BackgroundScreen*)arg0)->bg2ScrollX=0x600;
((BackgroundScreen*)arg0)->bg3ScrollX=0x600;
((BackgroundScreen*)arg0)->bg1ScrollDrawn=zero;
((BackgroundScreen*)arg0)->bg2ScrollDrawn=zero;
((BackgroundScreen*)arg0)->bg3ScrollDrawn=zero;
((BackgroundScreen*)arg0)->bg1Strip=zero;
((BackgroundScreen*)arg0)->bg2Strip=zero;
((BackgroundScreen*)arg0)->bg3Strip=zero;
}
    /* BG1/BG2/BG3 vertical scroll = 0 */
    ((i16 *)SceneContext_GetDisplayRegs(arg0))[0xB] = (shadow = 0);
    ((i16 *)SceneContext_GetDisplayRegs(arg0))[0xD] = (shadow = 0);
    ((i16 *)SceneContext_GetDisplayRegs(arg0))[0xF] = (shadow = 0);
}
