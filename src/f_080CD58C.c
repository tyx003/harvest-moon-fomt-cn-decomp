#include "prelude.h"
#undef EC

i32 func_080CD58C(void *arg0)
{
  i32 temp_r0;
  i32 temp_r2;
  i32 var_r0;
  i32 var_r3;
  var_r3 = 10;
  temp_r2 = *((i32 *) (((i8 *) arg0) + 4));
  if (temp_r2 <= 8)
  {
    var_r0 = *((i32 *) (((i8 *) (*((void **) arg0))) + 0x7c));
  }
  else
  {
    var_r0 = *((i32 *) (((i8 *) (*((void **) arg0))) + 0x78));
    var_r3 = 1;
  }
  if (var_r0 == (temp_r0 * 0))
  {
 do { var_r3 = temp_r2; } while (0);
  }
  temp_r0 = *((i32 *) (((i8 *) arg0) + 4));
  if (var_r3 != temp_r0)
  {
    *((i32 *) (((i8 *) arg0) + 8)) = temp_r0;
    *((i32 *) (((i8 *) arg0) + 4)) = var_r3;
  }
  return var_r3;
}
