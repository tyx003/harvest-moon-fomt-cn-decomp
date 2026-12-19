#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern void func_080D2F04(void *, void *, u32);
inline static u32 mask(u32 a, u32 b)
{
  return a & b;
}

inline static u32 aligned(u32 x)
{
  u32 ok = 0;
  if ((x & 7) == 0)
    ok = 1;
  return ok;
}

void func_0804E604(u32 size, u8 *dest, u32 x, u32 y, u32 w, u32 h, u32 pal)
{
  u32 color;
  u32 fill;
  u32 tw;
  u32 th;
  u32 w8;
  u32 h8;
  u32 tmp;
  u32 cnt;
  u32 stride;
  u8 *p; u32 m;
  color = pal & 15;
  color |= color << 4;
  color |= color << 8;
  fill = color | (color << 16);
  tw = (u16) size;
  th = size >> 16;
  do
  {
    do
    {
      w8 = tw * 8;
    }
    while (0);
  }
  while (0);
  h8 = th * 8;
  if ((((x == 0) && (y == 0)) && (w >= w8)) && (h >= h8))
  {
    tw *= th << 5;

    tmp = fill;
    tw = ((tw >> 2) & 0x1FFFFF) | 0x1000000;
    func_080D2F04(&tmp, dest, tw);
    return;
  }
  if (x >= tw)
  {
    return;
  }
  if (y >= th)
  {
    return;
  }
  cnt = x + w;
  if (cnt >= w8)
  {
    w = w8 - x;
  }
  if ((y + h) >= h8)
  {
    h = h8 - y;
  }
  if (!aligned(x))
  {
    return;
  }
  if (!aligned(y))
  {
    return;
  }
  if (!aligned(w))
  {
    return;
  }
  if (!aligned(h))
  {
    return;
  }
  h >>= 3;
  p = dest + ((((y >> 3) * tw) + (x >> 3)) << 5);
  stride = tw << 5;
  m = mask(w, 0x3FFFFFF8); do { m = mask(m, 0x1FFFFF); } while (0);
  ;
  do
  {
    tmp = fill;
    func_080D2F04(&tmp, p, m | 0x1000000);
    p += stride;
  }
  while ((--h) != 0);
}
