#include "prelude.h"
#undef EC

typedef struct 
{
  u8 pad[0x6C];
  u32 a[2];
  u32 b[2];
} O9E;
u32 func_080D099C(void);
u8 func_080B9998(u8 *o, u8 idx, u8 next);
void func_080B9850(O9E *obj, i32 i)
{
  O9E *o = obj;
  u8 idx;
  u8 next;
  i32 v;
  i32 coin;
  u32 new_var;
  idx = (u8) i;
  next = idx + 1;
  if (next > 1)
  {
    next = 0;
  }
  v = o->b[idx << 4];
  if (((func_080D099C() & 0xFFFF) >> 8) < (((u8 *) o) - (-(idx << 6)))[0x8E])
  {
    coin = (func_080D099C() & 0xFFFF) >> 15;
    switch (func_080B9998((u8 *) o, idx, next))
    {
      case 0:
        v = o->b[idx << 4];
        break;

      case 4:
        if (coin > 0)
      {
add_one:
        v = o->b[idx << 4] + 1;
      }
        break;

      case 5:
        if (coin > 0)
      {
        v = o->b[idx << 4] + 1;
      }
      else
      {
        v = o->b[idx << 4] + 2;
      }
        break;

      case 1:
        goto add_one;

      case 6:
        if (coin > 0)
      {
        v = o->b[idx << 4] + 3;
      }
      else
      {
        v = o->b[idx << 4] + 2;
      }
        break;
        break;

      case 2:
        v = o->b[idx << 4] + 2;
        break;

      case 7:
        if (coin > 0)
      {
        v = (new_var = o->b[idx << 4]) + 3;
      }
        break;

      case 3:
        v = o->b[idx << 4] + 3;
        break;

    }

  }
  if (v > 3)
  {
    v -= 4;
  }
  o->b[idx << 4] = v;
  o->a[idx << 4] = 0;
}
