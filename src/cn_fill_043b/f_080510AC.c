#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

inline static void DrawRow(u16 *row, u32 x, u32 w, u16 l, u16 m, u16 r)
{
  u16 *q;
  u16 *end;
  q = row + x;
  *(q++) = l;
  end = row + ((x + w) - 1);
  do
  {
    *(q++) = m;
  }
  while (q != end);
  *q = r;
}

void func_080510AC(u16 *dst, u32 x, u32 y, u32 w, u32 h, u32 ch, u32 pal)
{
  u16 c;
  u16 t1;
  u16 t2;
  u16 m1;
  u16 m2;
  u16 m3;
  u16 b1;
   short pad;
  u16 b2;
   int pad2;
  u16 b3;
  u16 *p;
  u16 *last;
  int new_var;
  u32 col;
  col = x & 31;
  if ((col + w) > 32)
  {
    w = 32 - col;
  }
  y &= 31;
  if ((y + h) > 32)
  {
    h = 32 - y;
  }
  c = (ch & 1023) | ((pal << 12) & 0xF000);
  ;
  p = dst + (y * 32);
  t1 = c + 1;
  t2 = c + 4;
  DrawRow(p, col, w, c, t1, t2);
  p += 32;
  y += h;
  m1 = c + 2;
  m2 = c + 3;
  m3 = c + 8;
  last = dst + ((y * (new_var = 32)) - new_var);
  do
  {
    DrawRow(p, col, w, m1, m2, m3);
    p += 32;
  }
  while (p != last);
  b1 = c + 5;
  b2 = c + 7;
  b3 = c + 6;
  DrawRow(p, col, w, b1, b2, b3);
}
