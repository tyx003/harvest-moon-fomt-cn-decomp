#include "prelude.h"
#undef EC
//建议名：	Mine_ScatterSpringFloor（mode 0，泉边矿）
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809D2DC(void *);
i32 func_0809D2F0(void *);
i32 func_0809CE50(void *, i32);
i32 func_0809CEA8(void *, i32);
i32 func_080D099C(void);
u32 __umodsi3(i32, u32);
u32 func_080D0692(i32, u32);
extern i32 D_08103A78[];
extern i32 D_08103AD8[];
extern u8 D_08103A8C[][5];
extern u8 D_08103B00[][10];
typedef struct GenCell
{
  u16 kind : 4;
  u16 item : 6;
  u16 terrain : 6;
} __attribute__((packed, aligned(2))) GenCell;
typedef struct GenGrid
{
  u32 header;
  GenCell cells[1][28];
} GenGrid;
typedef struct GenPoint
{
  u8 x;
  u8 y;
  u8 pad[2];
} GenPoint;
inline static i32 CellKind(GenGrid *obj, i32 x, i32 y)
{
  i32 k;
  k = obj->cells[y][x].kind;
  return k;
}

inline static i32 CheckNeighbors(GenGrid *obj, u32 x, u32 y, u32 width, i32 height, i32 value)
{
  i32 yy;
  i32 xx;
  if (value == 1)
  {
    if ((((y != 0) && (y < ((u32) (height - 1)))) && (x != 0)) && (x < (width - 1)))
    {
      for (yy = y - 1; yy < ((i32) (y + 2)); yy++)
      {
        if ((yy >= 0) && (yy < height))
        {
          for (xx = x - 1; xx < ((i32) (x + 2)); xx++)
          {
            if ((xx >= 0) || (xx < ((i32) width)))
            {
              if (CellKind(obj, xx, yy) == 3)
              {
                value = 0;
                break;
              }
            }
          }

          if (value == 0)
            break;
        }
      }

    }
    else
      value = 0;
  }
  return value;
}

void func_0809CBA0(GenGrid *obj, i32 level, i32 count, GenPoint *excluded)
{
  u32 width;
  i32 height;
  i32 table;
  u32 start;
  u32 total;
  u32 n;
  u32 pos;
  u32 x;
  u32 y;
  u32 x2;
  i32 random;
  i32 k;
  i32 k2;
  i32 value;
  i32 valid;
  i32 attempt;
  i32 k1;
  u32 y2;
  width = func_0809D2DC(obj);
  height = func_0809D2F0(obj);
  table = func_0809CE50(obj, level);
  start = __umodsi3(func_080D099C() >> 4, height * width);
  n = 0;
  if (n < (height * width))
  {
    total = height * width;
    do
    {
      pos = start + n;
      if (pos >= total)
      {
        pos -= total;
      }
      x = __umodsi3(pos, width);
      y = func_080D0692(pos, width);
      if (CellKind(obj, x, y) <= 1)
      {
        random = (func_080D099C() >> 4) & 255;
        for (k1 = 0; k1 <= 4; k1++)
        {
          if (D_08103A8C[table][k1] != 0)
          {
            if (random < D_08103A8C[table][k1])
            {
              value = CheckNeighbors(obj, x, y, width, height, D_08103A78[k1]);
              obj->cells[y][x].terrain = value;
              break;
            }
            random -= D_08103A8C[table][k1];
            if (random < 0)
            {
              break;
            }
          }
        }

      }
      n++;
    }
    while (n < total);
  }
  table = func_0809CEA8(obj, level);
  while (count > 0)
  {
    valid = 0;
    attempt = 1;
    do
    {
      x2 = __umodsi3(func_080D099C() >> 8, width);
      y2 = __umodsi3(func_080D099C() >> 8, height);
      if (CellKind(obj, x2, y2) == 0)
      {
        valid = 1;
        for (k2 = 0; k2 <= 11; k2++)
        {
          if ((excluded[k2].x == x2) && (excluded[k2].y == y2))
          {
            valid = 0;
            break;
          }
        }

        if (valid == 1)
        {
          obj->cells[y2][x2].kind = 4;
          random = (func_080D099C() >> 8) & 255;
          for (k = 0; k <= 9; k++)
          {
            if (D_08103B00[table][k] != 0)
            {
              if (random < D_08103B00[table][k])
              {
                obj->cells[y2][x2].item = D_08103AD8[k];
                break;
              }
              random -= D_08103B00[table][k];
              if (random < 0)
              {
                break;
              }
            }
          }

        }
      }
      if (!valid)
      {
        attempt++;
      }
      else
      {
        break;
      }
    }
    while (attempt <= 9);
    count--;
  }

}
