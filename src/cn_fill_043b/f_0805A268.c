#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0805A458(i32, i32, i32, i32, i32);
void func_0805A3B0(i32, i32, i32, i32, i32, i32, i32); /* AppendDrawRecord(ui, x, y, tile, style): append to the record list at ui+0x738, count at ui+0x8B8 */

/* Stats page renderer.  Rebuilds the tile-draw record list: page 0 draws
 * label 0x18 plus a 10-digit money value from ui+0x10F4 (suffix tile 12);
 * the other pages draw an 11-tile title row (tiles 13..23) at y=4, a
 * 5-digit percentage from ui+0x10F8 and a 4-digit value from ui+0x10FE
 * (suffix tile 10), and label 0x18 at a row scrolled by ui+0x10DE*16+0x30.
 * Both pages finish with a 1-digit page counter (ui+0x10FC + 1) and four
 * label-plus-two-percentages rows (2 digits, suffix 10) read from the
 * 0x2C-stride table at ui+0x110C, fields at +0x28/+0x2A of each entry. */
void func_0805A268(u8 *ui, i32 page)
{
    i32 row, y, i;
    i32 twoDigits;
    i16 *stats;

    *(u16 *)(ui + 0x8B8) = 0;
    if (page == 0) {
        func_0805A458((i32)ui, 0x10, 4, 0x14, 1);
        func_0805A3B0((i32)ui, 0x28, 4, 1, *(u32 *)(ui + 0x10F4), 10, 12);
    } else {
        i = 0;
        do {
            func_0805A458((i32)ui, i * 16 + 8, 4, i + 13, 1);
            i++;
        } while (i <= 6);
        func_0805A3B0((i32)ui, 0x88, 4, 1, *(u32 *)(ui + 0x10F8), 5, 10);
        func_0805A3B0((i32)ui, 0xA0, 0x78, 2, *(i16 *)(ui + 0x10FE), 4, 10);
        func_0805A458((i32)ui, 0, (*(i16 *)(ui + 0x10DE) << 4) + 0x30, 0x14, 2);
    }
    func_0805A3B0((i32)ui, 0x10, 0x20, 2, *(i16 *)(ui + 0x10FC) + 1, 1, 0);
    stats = (i16 *)(ui + 0x110C);
    twoDigits = 2;
    y = 0x30;
    row = 3;
    do {
        func_0805A3B0((i32)ui, 0x88, y, 2, stats[0x14], twoDigits, 11);
        func_0805A3B0((i32)ui, 0xC0, y, 2, stats[0x15], twoDigits, 10);
        y += 0x10;
        row--;
        stats += 0x16;
    } while (row >= 0);
}
