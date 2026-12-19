#include "prelude.h"
#undef EC

typedef struct CellAA
{
  u32 flag : 1;   /* cell flag bit: set by mode 4, cleared by the other modes */
  u32 b : 1;
  u32 tile : 15;  /* cell tile id */
  u32 rest : 15;
} CellAA;
typedef struct MapAA
{
  u32 a;
  void *resource;      /* resolved by func_080A40D0; u16 map width at +0x20 */
  u8 pad[12];
  u16 *map14;          /* BG map layer used for rows y and y+1 */
  u16 *map18;          /* BG map layer used for row y-1 */
  u8 pad2[13];
  u8 dirty;
  u8 pad3[2];
  CellAA *cells;       /* per-cell tile/flag grid, width x height */
} MapAA;
void *func_080A40D0(i32);
void *func_080D314C(void *, const void *, u32);
inline static u16 *rowAA(MapAA *p, i32 x, i32 row, i32 w, i32 kind)
{
  i32 n;
  u16 *base;
  n = w * row;
  if (kind)
    base = p->map18;
  else
    base = p->map14;
  return (u16 *) ((n * 2) + ((x * 2) + ((u32) base)));
}

inline static CellAA *cellAA(MapAA *p, i32 x, i32 y, i32 w)
{
  i32 n;
  CellAA *base;
  n = x + (w * y);
  base = p->cells;
  return (CellAA *) ((n * 4) + ((u32) base));
}

/* Cell word with the 15-bit tile field blanked (flag/b/rest bits kept). */
inline static u32 clearAA(CellAA *p)
{
  u32 v;
  v = *((u32 *) p);
  return v & 0xFFFE0003;
}

/* Overwrite the tile field of the 2x2 cell block at (x, y). */
inline static void tilesAA(MapAA *p, i32 x, i32 y, i32 w, u32 tile)
{
  CellAA *upper;
  CellAA *lower;
  upper = cellAA(p, x, y, w);
  lower = cellAA(p, x, y + 1, w);
  *((u32 *) (lower + 1)) = clearAA(lower + 1) | (tile << 2);
  lower[0].tile = tile;
  upper[1].tile = tile;
  upper[0].tile = tile;
}

/* Set the flag bit of the 2x2 cell block at (x, y). */
inline static void flagsAA(MapAA *p, i32 x, i32 y, i32 w, u32 flag)
{
  CellAA *upper;
  CellAA *lower;
  upper = cellAA(p, x, y, w);
  lower = cellAA(p, x, y + 1, w);
  *(u8*)(lower+1) = (*(i8*)(lower+1) & -2) | flag;
  lower[0].flag = flag;
  upper[1].flag = flag;
  upper[0].flag = flag;
}

/* Stamp a 2x2-cell block of the tile map: when `tiles` is given, copy its six
 * u16 tiles into the BG map layers (row y-1 of two tiles into map18, rows y
 * and y+1 into map14) and mark the map dirty.  mode 2/3 rewrite the block's
 * cell tiles with 978/979; mode 4 sets the cells' flag bit, every other mode
 * clears it.  The map width comes from the resource object at +0x20. */
void func_080A9F78(MapAA *p, i32 x, i32 y, u32 mode, u16 *tiles)
{
  i32 w;
  u32 flag;
  CellAA *upper;
  CellAA *lower;
  int new_var;
  w = *((u16 *) (((u8 *) func_080A40D0((i32) p->resource)) + 32));
  
  if (tiles)
  {
    func_080D314C(rowAA(p, x, y - 1, w, 1), tiles, 4);
    func_080D314C(rowAA(p, x, y, w, 0), tiles + 2, 4);
    func_080D314C(rowAA(p, x, y + 1, w, 0), tiles + 4, 4);
    p->dirty = 1;
  }
  flag = 0;
  switch (mode)
  {
    case 0:

    case 1:
      break;

    case 2:
      tilesAA(p, x, y, w, 978);
      flag = 0;
      break;

    case 3:
      tilesAA(p, x, y, w, 979);
      flag = 0;
      break;

    case 4:
      flag = 1;
      break;

  }

  flagsAA(p, x, y, w, flag);
}
