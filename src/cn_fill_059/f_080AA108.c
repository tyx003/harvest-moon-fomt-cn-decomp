#include "prelude.h"
#undef EC

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
/* One 4-byte map cell: bit 0 of the low halfword marks the tile occupied,
 * the high halfword carries a 15-bit value (here the plot's overlay id). */
typedef struct
{
  u16 occupied : 1;
  u16 rest : 15;
  u16 flag : 1;
  u16 value : 15;
} MapCell;
i32 func_0800A084(i32);
i32 func_0800A0AC(i32);
i32 func_0800AF00(i32);
void *func_080A40D0(i32);
i32 func_080D314C(i32, i32, i32); /* func_080D314C wrapper: (dst, src, size) */

/* byte address of tile (x,y) in the u16 tilemap whose base pointer lives at
 * `layer` (map+0x10 ground layer, map+0x14 object layer, map+0x18 top layer) */
inline static i32 tile(i32 w, i32 y, i32 x, i32 *layer)
{
  i32 a = w * y;
  i32 b = *layer;
  return (a * 2) + ((x * 2) + b);
}
static inline i32 inline_fn(i32 arg0)
{
  return func_0800A0AC(arg0);
}

/* Draws farm plot `plot` as a 2x2-tile patch at tile (x,y) of the map:
 * the soil's ground tiles into layer map+0x10, and when `overlay` is given
 * (a ripe crop: 6 tiles) its top row into layer map+0x18 one row above and
 * its lower 2x2 into the object layer map+0x14; then flags the four covered
 * cells (map+0x2C array) occupied with the plot's cell value and marks the
 * map dirty (byte map+0x29). */
void func_080AA108(void *map, i32 x, i32 y, i32 plot, i32 overlay)
{
  i32 sp0;
  i32 sp4;
  i32 sp8;
  i32 temp_r0;
  i32 cellValue; i32 occupied;
  i32 cellOff;
  i32 cells;
  i32 off2;
  i32 w;
  void *cellTop;
  void *cellBottom;
  void *cellTop2;
  void *cellBottom2;
  sp0 = x;
  sp4 = plot;
  w = *((u16 *) (((u8 *) func_080A40D0(*((i32 *) (((u8 *) map) + 4)))) + 32));
  temp_r0 = func_0800AF00(sp4);
  if (temp_r0)
  {
    do{func_080D314C(tile(w, y, sp0, (i32 *) (((u8 *) map) + 16)), temp_r0, 4);}while(0);
    func_080D314C(tile(w, y + 1, sp0, (i32 *) (((u8 *) map) + 16)), temp_r0 + 4, 4);
    *((u8 *) (((u8 *) map) + 41)) = 1;
  }
  temp_r0 = w * y;
  sp8 = y + 1;
  if (overlay)
  {
    func_080D314C(tile(w, y - 1, sp0, (i32 *) (((u8 *) map) + 24)), overlay, 4);
    func_080D314C(tile(1, temp_r0, sp0, (i32 *) (((u8 *) map) + 20)), overlay + 4, 4);
    func_080D314C(tile(w, sp8, sp0, (i32 *) (((u8 *) map) + 20)), overlay + 8, 4);
    *((u8 *) (((u8 *) map) + (cells = 41))) = 1;
  }
  occupied = func_0800A084(sp4); if (HZ(w)) *(i32 *) map = occupied;
  cellOff = sp0 + temp_r0;
  {i32 bs = *((i32 *) (((u8 *) map) + 44));
  cellOff <<= 2;
  cellTop = (void *) (cellOff + bs);
  off2 = (sp0 + (w * sp8)) * 4;
  cellBottom = (void *) (off2 + bs);}
  temp_r0 = 1 & (i32)occupied; ((MapCell *) (((u8 *) cellBottom) + 4))->occupied = temp_r0;
  ((MapCell *) cellBottom)->occupied = temp_r0;
  ((MapCell *) (((u8 *) cellTop) + 4))->occupied = temp_r0;
  ((MapCell *) cellTop)->occupied = temp_r0;
  cellValue = inline_fn(sp4);
  cells = *((i32 *) (((u8 *) map) + 44));
  cellOff += cells;
  cellTop2 = (void *)(cellOff + 4);
  do{off2 += cells;}while(0);
  cellBottom2 = (void *)(off2 + 4);
  ((MapCell *) cellOff)->value = ((MapCell *) cellTop2)->value = ((MapCell *) off2)->value = ((MapCell *) cellBottom2)->value = cellValue;
}
