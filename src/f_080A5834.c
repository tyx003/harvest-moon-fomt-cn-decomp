// WCFLAGS: -mlong-calls
#include "prelude.h"
#undef EC

typedef union
{
  struct
  {
    u8 lo;
    u8 hi;
    u16 top;
  } b;
  struct
  {
    u16 lo;
    u16 top;
  } h;
  struct
  {
    i8 lo;
    u8 hi;
    u16 top;
  } sb;
  struct
  {
    i16 lo;
    u16 top;
  } sh;
  u32 raw;
} Pos5;

typedef void Fn5(u8 *, u8 *, u8 *, Pos5);

extern Fn5 D_03000C2C;

void func_080A5834(u8 *obj, i32 x, i32 y)
{
  u32 i; i32 yo;
  u8 *p2;
  u8 *p1;
  u8 *p3;
  u32 t; u32 n;
  Pos5 pos;
  i = 0;
  x &= 31;
  p2 = *((u8 **) (obj + 0x20));
  p1 = *((u8 **) (obj + 0x1C));
  p3 = *((u8 **) (obj + 0x24));
  yo = ((u8)(y & 31) << 4) << 1;
  do
  {
    t = (((i32) pos.sb.lo) & (~31)) | x;
    pos.b.lo = t;
    t = (((i32) pos.sh.lo) & (~0x3E0)) | yo;
    pos.h.lo = t;
    D_03000C2C(p3, p1, p2, pos);
    p2 += 32;
    p1 += 32;
    p3 += 32;
  } while (++i < 15);
  obj[0x2A] = 1;
}
