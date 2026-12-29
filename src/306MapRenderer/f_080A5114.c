#include "prelude.h"
#undef EC

void func_080A5398(void *, i32, i32);
void func_080A5114(void *obj, u8 *p, i32 arg2, int arg3, i32 arg4)
{
  i32 a2 = arg2;
  void *new_var;
  int new_var3;
  int new_var4;
  u32 new_var2;
  u32 m;
  u32 lo;
  u32 hi;
  u32 lo2;
  u32 hi2;
  u32 lo3;
  u32 lo4;
  i32 x;
  void (*fn)(void *, i32, i32, i32);
  *((u32 *) obj) = (((u32) (*((u16 *) p))) << 22) >> 22;
  lo = p[1] >> 2;
  hi = *((u16 *) (p + 2));
  if (1)
  {
    m = 0x3FF;
    *((u32 *) (((u8 *) obj) + 8)) = (((hi & m) << 6) | lo) << 16;
  }
  lo2 = p[3] >> 2;
  hi2 = *((u16 *) (p + 4));
  *((u32 *) (((u8 *) obj) + 12)) = (((hi2 & m) << 6) | lo2) << 16;
  new_var = obj;
  fn = *((void (**)(void *, i32, i32, i32)) (((u8 *) (*((void **) (((u8 *) new_var) + 0x90)))) + 0x14));
  new_var2 = m;
  fn(new_var, a2, arg3, arg4);
  lo3 = p[1] >> 2;
  x = (i16) (((new_var4 = (*((u16 *) (p + 2))) & new_var2) << 6) | lo3);
  lo4 = p[3] >> 2;
  func_080A5398(obj, x, (i16) (((new_var3 = (*((u16 *) (p + 4))) & new_var2) << 6) | lo4));
}
