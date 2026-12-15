#include "prelude.h"
#undef EC

u32 func_0800DB10(u8 *p);

u32 func_080CD9D4(u8 *self, u8 v)
{
  u8 t = v;

  switch (func_0800DB10(&t))
  {
  case 5:
  case 13:
  case 21:
  case 29:
  case 37:
  case 45:
    return 1;
  default:
    break;
  }
  return 0;
}
