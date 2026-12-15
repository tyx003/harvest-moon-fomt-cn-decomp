#include "prelude.h"

inline static i32 GetPlotCell(i32 base, i32 x, i32 y, i32 index)
{
  i32 ok = 0;
  i32 p;
  if ((((x >= 0) && (y >= 0)) && (x <= 42)) && (y <= 24))
    ok = 1;
  if (ok)
    p = base + (index * 4);
  else
    p = 0;
  return p;
}

static inline i32 GetPlotCellXY(i32 base, i32 x, i32 y, i32 k)
{
  i32 ok = 0;
  i32 p;
  if (x >= 0 && y >= 0 && x <= 42 && y <= 24)
    ok = 1;
  if (ok)
    p = base + (x + y * k) * 4;
  else
    p = 0;
  return p;
}
i32 D_0800AF3C(i32, i32, i32);
static inline i32 CombineWithNeighbours(i32 b, i32 x, i32 y, i32 idx, i32 k)
{
  i32 cell = idx * 4 + b;
  i32 below, above; below = GetPlotCellXY(b, x, y + 1, k); above = GetPlotCellXY(b, x, y - 1, k); y = 0; return D_0800AF3C(cell, below, above);
}
typedef i32 M2C_UNK;
typedef i8 M2C_UNK8;
typedef i16 M2C_UNK16;
typedef i32 M2C_UNK32;
M2C_UNK D_080AB0C4(i32, i32, i32, i32);
i32 sub_0800A3DC(i32);
i32 D_0800AF3C(i32, i32, i32);
M2C_UNK sub_0800D250(i32, i32);
i32 DecodePlotChange(void *, u16 *, i32 *);
M2C_UNK D_080AA108(i32, i32, i32, i32, i32);
i32 sub_080D395C(void *, i32);
typedef struct 
{
  i32 id;
  u16 outX;
  u16 outY;
  u16 tileX;
  u16 tileY;
} PlotChange;
/* func_0801CFD0: applies one decoded change to the farm field's plot
 * grid (43x25 cells of 4 bytes at *(field+0x1038)+0x9DC). DecodePlotChange
 * fills PlotChange from the packed payload in *change; if it succeeds, the
 * change kind (sub_0800A3DC of the item id) drives: kind 1 also marks the
 * field word at +0x5F0 (sub_0800D250); kinds 0 and 2 share the tail. When the
 * owner's vtable+0x14 getter returns 2, an effect is spawned at
 * (outX*8+8, outY*8+0x10) through the owned object at field+0x1028; when it
 * matches the payload's low 10 bits, the three rows tileY-1..tileY+1 of column
 * tileX are redrawn: each in-bounds plot is re-rendered by D_080AA108 (on
 * the sprite manager at field+4) with the neighbour-combined ground variant
 * from D_0800AF3C (current cell plus the cells one row above and below).
 * Returns kind != 0 (1/0), or 0 when the decode failed. */
u32 func_0801CFD0(void *field, u16 *change)
{
  PlotChange desc; i32 colCount[1];
  i32 kind;
  i32 fieldBase;
  i32 drawX;
  i32 rowsLeft;
  i32 grid;
  i32 negKind;
  i32 kind0;
  i32 cell;
  i32 drawY;
  i32 temp_r10;
  i32 temp_r1;
  i32 temp_r1_2;
  i32 temp_r2_2;
  i32 var_r0;
  i32 var_r1;
  i32 var_r1_2;
  u16 *new_var;
  i32 var_r2;
  i32 var_r3;
  i32 var_r3_2;
  i32 row;
  i32 cellIndex;
  i32 drawYStep;
  u16 temp_r2;
  i32 temp_r4;
  colCount[0]=43;
  {
    PlotChange *d;
    d = &desc;
    d->id = 0;
    d->outX = 0;
    d->outY = (short) 0;
    d->tileX = (unsigned) 0;
    d->tileY = 0;
  }
  if ((DecodePlotChange(field, change, (i32 *) (&desc)) << 0x18) != 0)
  {
    kind0 = sub_0800A3DC(desc.id);
    kind = kind0;
    if (kind0 != 1)
    {
      if (kind <= 1)
      {
      }
      else
        if (kind != 2)
      {
      }
      else
      {
        goto common;
      }
    }
    else
    {
      sub_0800D250((*((i32 *) (((i8 *) field) + 0x1038))) + 0x5F0, 1);
      common:
      if ((*((i32 (**)(void *)) (((u8 *) (*((void **) field))) + 0x14)))(field) == 2)
      {
        D_080AB0C4(*((i32 *) (((i8 *) field) + 0x1028)), ((*((u16 *) (((i8 *) (&desc)) + 4))) * 8) + 8, ((*((u16 *) (((i8 *) (&desc)) + 6))) * 8) + 0x10, 0);
      }

      ;
      if ((*((i32 (**)(void *)) (((u8 *) (*((void **) field))) + 0x14)))(field) != (((u32) ((*change) << 0x16)) >> 0x16))
      {
      }
      else
      {
        temp_r1 = *((i32 *) (((i8 *) field) + 0x1038));
        fieldBase = temp_r1 - -0x14;
        temp_r4 = *((u16 *) (((i8 *) (&desc)) + 8));
        temp_r2 = *((u16 *) (((i8 *) (&desc)) + 0xA));
        
        drawX = *((u16 *) (((i8 *) (&desc)) + 4));
        drawY = *((u16 *) (((i8 *) (&desc)) + 6));
        grid = temp_r1 + 0x9DC;
        drawYStep = drawY - 2;
        {
          i32 t = temp_r2;
          t *= colCount[0];
          t += temp_r4;
          cellIndex = t - 43;
        }
        row = temp_r2 - 1;
        rowsLeft = 2;
        do
        {
          var_r3 = GetPlotCell(grid, temp_r4, row, cellIndex);
          if (var_r3 != 0)
          {
            temp_r10 = *((i32 *) (((i8 *) field) + 4));
            D_080AA108(temp_r10, drawX, drawYStep, var_r3, CombineWithNeighbours(fieldBase + 0x9C8, temp_r4, row, cellIndex, colCount[0]));
          }
          drawYStep += 2;
          cellIndex += 0x2B;
          {i32 one; do{one=1;}while(0); row += one;}
          rowsLeft = rowsLeft - 1;
        }
        while (rowsLeft >= 0);
      }
    }
    return ((u32) ((-kind) | kind)) >> 31;
  }
  else
  {
    return 0;
  }
}
