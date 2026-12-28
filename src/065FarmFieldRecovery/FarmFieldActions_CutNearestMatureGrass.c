/* HMcn semantic names: generated ABI aliases */
#define FarmFieldActions_CutNearestMatureGrass func_0801DC48
#include "prelude.h"

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
i32 sub_0800A3DC(i32);
i32 D_0800AF3C(i32, i32, i32);
void D_080AA108(i32, i32, i32, i32, i32);
i32 _call_via_r1(void *, i32);
inline static i32 getcell(i32 base, i32 x, i32 y, i32 index)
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

inline static i32 getcell2(i32 base, i32 x, i32 y0, i32 k)
{
  i32 ok;
  i32 y = y0;
  i32 p;
  ok = HZ(y);
  if ((((x >= 0) && (y >= 0)) && (x <= 42)) && (y <= 24))
    ok = 1;
  if (ok)
    p = base + (((y * k) + x) * 4);
  else
    p = 0;
  return p;
}

inline static volatile long long Combine(i32 b, i32 x, i32 y, i32 idx, i32 k)
{
  i32 cell = (idx * 4) + b;
  i32 below;
  i32 above;
  below = getcell2(b, x, y + 1, k);
  y -= 1;
  above = getcell2(b, x, y, k);
  return D_0800AF3C(cell, below, above);
}

i32 FarmFieldActions_CutNearestMatureGrass(void *obj, i16 *pos)
{
  i32 best;
  u32 by;
  i32 xx;
  i32 dest;
  i32 k;
  i32 map;
  u8 *new_var;
  i32 py;
  u32 bx;
  i32 found;
  u32 y;
  u32 next;
  i32 stride; i32 kk;
  u32 zz;
  kk = 43;
  best = 0;
  bx = 0;
  by = 0;
  found = 0;
  y = 0;
  zz = 0;
  map = (*((i32 *) (((u8 *) obj) + 0x1038))) + 0x9DC;
  do
  {
    u32 x = 0;
    i32 px;
    u32 *c;
    next = y + 1;
    px = 0x118;
    c = (u32 *) ((y * 172) + map);
    py = (y * 16) + 184;
    do
    {
      u32 v = *c;
      if ((((v << 24) >> 26) == 20) && (((v << 20) >> 28) == 5))
      {
        i32 dx = px - pos[0];
        i32 dy = py - pos[1];
        i32 d = (dx * dx) + (dy * dy);
        i32 dd = d + zz;
        if ((!found) || (d < best))
        {
          found = 1;
          bx = x;
          do
          {
            by = y;
          }
          while (0);
          best = dd;
        }
      }
      px += 16;
      c++;
      x++;
    }
    while (x <= 42);
    stride = 43;
    y = next;
  }
  while (y <= 24);
  if (found)
  {

  {
    i32 base = (*((i32 *) (((u8 *) obj) + 0x1038))) + 0x9DC;
    i32 idx = bx + (stride * by);
    sub_0800A3DC(base + (idx * 4));
    if ((_call_via_r1(obj, *((i32 *) ((*((u8 **) obj)) + 20))) + (i32)((u32)(u16)(u32)zz >> 16)) == 2)
    {
      i32 yy;
      i32 i5;
      i32 cy;
      xx = (bx * 2) + 34;
      new_var = ((u8 *) obj) + 4;
      next = (by * 2) + 20;
      dest = *((i32 *) new_var);
      yy = next;
      i5 = idx - 43;
      cy = by - 1;
      k = 2;
      do
      {
        i32 c = getcell((*((i32 *) (((u8 *) obj) + 0x1038))) + 0x9DC, bx, cy, i5);
        if (c != 0)
        {
          D_080AA108(dest, xx, yy, c, Combine((*((i32 *) (((u8 *) obj) + 0x1038))) + 0x9DC, bx, cy, i5, kk));
        }
        yy += 2;
        i5 += 43;
        {
          i32 one;
          do
          {
            one = 1;
          }
          while (0);
          cy += one;
        }
      }
      while ((--k) >= 0);
    }
  }
    return 1;
  }
  return 0;
}
