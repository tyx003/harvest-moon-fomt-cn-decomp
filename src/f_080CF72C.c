#include "prelude.h"
#undef EC

i32 func_080A40D0(i32);
i32 func_0800AF00(i32);
i32 func_0800A084(i32);
void func_080D314C(void *, void *, i32);
typedef struct
{
  u8 flag : 1;
} Bit8;

/* Twin of DrawFieldPlot (func_080A9F54) without the cell-value stores: draws
 * farm plot `plot` as a 2x2-tile patch at tile (x,y) of the map - ground
 * tiles into layer map+0x10, a 6-tile crop `overlay` into layers map+0x18
 * (top row, one above) and map+0x14 - then only flags the four covered
 * cells (map+0x2C) occupied and marks the map dirty (map+0x29). */
void func_080CF72C(u8 *map, i32 x, i32 y, i32 plot, i32 overlay)
{
  i32 n;
  i32 src;
  i32 row;
  i32 next;
  i32 flag;
  i32 idx;
  i32 p2;
  i32 p1;
  int new_var;
  u32 bit;
  n = *((u16 *) (func_080A40D0(*((i32 *) (map + 4))) + 0x20));
  src = func_0800AF00(plot);
  if (src != 0)
  {
    i32 t;
    i32 b;
    t = n * y;
    b = *((i32 *) (map + 0x10));
    func_080D314C((void *) ((t * 2) + ((x * 2) + b)), (void *) src, 4);
    t = n * (y + 1);
    b = *((i32 *) (map + 0x10));
    func_080D314C((void *) ((t * 2) + ((x * 2) + b)), (void *) (src + 4), 4);
    *((u8 *) (map + 0x29)) = 1;
  }
  row = n * y;
  next = y + 1;
  if (overlay != 0)
  {
    i32 b;
    i32 t;
    t = n * (y - 1);
    b = *((i32 *) (map + 0x18));
    func_080D314C((void *) ((t * 2) + ((x * 2) + b)), (void *) overlay, 4);
    b = *((i32 *) (map + 0x14));
    func_080D314C((void *) ((row * 2) + ((x * 2) + b)), (void *) (overlay + 4), 4);
    t = next * n;
    b = *((i32 *) (map + 0x14));
    func_080D314C((void *) ((t * 2) + ((x * 2) + b)), (void *) (overlay + 8), 4);
    *((u8 *) (map + 0x29)) = 1;
  }
  flag = func_0800A084(plot);
  new_var = x + row;
  {
    i32 b;
    idx = new_var;
    b = *((i32 *) (map + 0x2C));
    p2 = (idx * 4) + b;
    idx = (next * n) + x;
    do
    {
      p1 = (idx * 4) + b;
    }
    while (0);
  }
  bit = flag & 1;
  ((Bit8 *) (p1 + 4))->flag = bit;
  ((Bit8 *) (p1 + 0))->flag = bit;
  ((Bit8 *) (p2 + 4))->flag = bit;
  ((Bit8 *) (p2 + 0))->flag = bit;
}
