#include "prelude.h"
#undef EC

extern i32 func_080A3FE0(i32);
extern i32 func_080D099C(void);
extern i32 func_080D0688(i32, i32);
extern u16 D_081049BC[][4];
typedef struct 
{
  u32 low : 16;
  u32 high : 16;
  i32 kind;
} ResultA;
ResultA func_080A38C8(i32 arg, u16 *p)
{
  ResultA v;
  u16 t;
  i32 c;
  i32 n;
  i32 r;
  u32 x;
  u32 z;
  v.kind = func_080A3FE0(arg);
  if (v.kind == 7)
  {
    *((u32 *) (&v)) = 0;
  }
  else
  {
    c = 3;
    x = ((u32) (*p)) << 27;
    if (((u8) (((x >> 3) + 0xFA000000) >> 24)) <= 2)
    {
      c = 0;
    }
    else
      if (((u8) ((((x >> 4) * 2) + 0xF7000000) >> 24)) <= 7)
    {
      c = 1;
    }
    else
      if (((u8) ((((x >> 5) * 4) + 0xEF000000) >> 24)) <= 2)
    {
      c = 2;
    }
    t = D_081049BC[v.kind][c];
    z = (u16)(t * 60);
    {
      u32 old;
      u32 mask;
      mask = 0xFFFF0000;
      old = *((u32 *) (&v));
      *((u32 *) (&v)) = (old & mask) | z;
    }
    n = 0;
    r = func_080D099C() >> 8;
    if (v.kind <= 6)
    {
      if (v.kind >= 0)
      {
        n = func_080D0688(r, 6) + 5;
      }
    }
    z = n * 6;
    {
      u32 high;
      u32 mask;
      u32 old;
      high = z << 16;
      mask = 0xFFFF;
      old = *((u32 *) (&v));
      *((u32 *) (&v)) = (old & mask) | high;
    }
  }
  return v;
}
