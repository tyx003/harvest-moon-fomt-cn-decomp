#include "prelude.h"
#undef EC
//建议名：Mine_GenerateFloorGrid（清空→header/steps→放上楼楼梯+到达格→scatter→复位）
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u8 kind : 4; u16 value : 6; u8 flag : 6; } __attribute__((packed, aligned(2))) FieldsCF;
typedef struct { u32 header; FieldsCF cells[28][28]; } Grid;
typedef struct { u32 x : 8; u32 y : 8; u32 pad : 16; } PtCF;
typedef struct { u8 x, y; u16 pad; } RetCF;
static inline void RetInit(RetCF *p) { p->x = 0; p->y = 0; }
i32 func_0809CBA0(Grid *, i32, i32, PtCF *);
i32 func_0809CF38(Grid *, i32, i32, PtCF *);
i32 func_0809D2DC(Grid *);
i32 func_0809D2F0(Grid *);
i32 func_080D099C();
static inline void PtInit(PtCF *p) { p->x = 0; p->y = 0; }
/* Lay out a field grid for the given level and mode: clear every cell, convert the
 * excluded byte points into tile coordinates, seal a random obstacle and its
 * neighbour, then scatter or place items before restoring the centre cell. */
RetCF func_0809C96C(Grid *grid, i32 mode, i32 level, PtCF *src, u32 count)
{
  PtCF points[12];
  RetCF result;
  u32 row, col;
  i32 pointIndex;
  i32 steps;
  RetInit(&result);
  {
    PtCF *point = points;
    i32 left = 11;
    do { PtInit(point); point++; left--; } while (left != -1);
  }
  for (row = 0; row < 28; row++)
    for (col = 0; col <= 27; col++)
    {
      grid->cells[row][col].kind = 0;
      grid->cells[row][col].value = 0;
      grid->cells[row][col].flag = 0;
    }
  if (src != 0)
    {u32 srcIndex; for (srcIndex = 0; srcIndex < count; srcIndex++) points[srcIndex] = src[srcIndex];}
  for (pointIndex = 0; pointIndex < 12; pointIndex++)
  {
    if ((u8)(points[pointIndex].x - 2) > 55) points[pointIndex].x = -1; else points[pointIndex].x = (points[pointIndex].x - 2) >> 1;
    if ((u8)(points[pointIndex].y - 7) > 55) points[pointIndex].y = -1; else points[pointIndex].y = (points[pointIndex].y - 7) >> 1;
  }
  if (level == 0)
  {
    grid->header = level;
    steps = 20;
  }
  else if (level == 9 && mode == 1)
  {
    grid->header = 4;
    steps = 40;
  }
  else if (level % 5u == 0)
  {
    grid->header = 1;
    steps = 300;
  }
  else if (level % 3u == 0)
  {
    grid->header = 2;
    steps = 100;
  }
  else
  {
    grid->header = 3;
    steps = 30;
  }
  if (level != 0)
  {
    u32 randCol, randRow, dir;
    i32 col, row;
    randCol = (u32)(func_080D099C() >> 8) % (u32)(func_0809D2DC(grid) - 2);
    col = randCol + 1;
    randRow = (u32)(func_080D099C() >> 8) % (u32)(func_0809D2F0(grid) - 2);
    row = randRow + 1;
    grid->cells[row][col].kind = 3;
    dir = (func_080D099C() >> 8) & 3;
    if (dir & 2)
    {
      if (dir & 1) col = randCol; else col++;
    }
    else
    {
      if (dir & 1) row = randRow; else row++;
    }
    result.x = col;
    result.y = row;
    grid->cells[result.y][result.x].kind = 1;
  }
  if (mode == 0)
    func_0809CBA0(grid, level, steps, points);
  else
    func_0809CF38(grid, level, steps, points);
  if (level != 0)
    grid->cells[result.y][result.x].kind = 0;
  return result;
}
