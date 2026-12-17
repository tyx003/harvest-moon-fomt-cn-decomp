#include "prelude.h"
#undef EC
typedef struct { u16 f0:9; u16 f1:7; } Hw3E;
extern i32 __divsi3(i32,i32);
extern i32 __modsi3(i32,i32);
void func_0806DE08(u8 *arg0) {
  i32 t; i32 a; i32 v; i32 b; i32 z; i32 n;
  struct { i32 ones, tens; } d;
  u8 c;
  
  ((Hw3E *)(arg0 + 0x3e))->f0 = (((i8)arg0[0x38]) << 5) + ((((i8)arg0[0x38]) << 1) + 2);
  if ((i8)arg0[0x39] > 0)
  {
    b = (i8)arg0[0x39];
    b--;
    v = b * 18;
    v += 64;
    arg0[0x3c] = v;
  }
  else
  {
    arg0[0x3c] = 40;
  }
  if ((*((i8 *)(arg0 + 0x39))) == 0)
  {
    c = arg0[0x38];
    arg0[0x279] = c;
    z = *((i8 *)(arg0 + 0x38));
    z += 10;
    *((u16 *)(arg0 + 0x4a)) = z;
  }
  else
  {
    n = arg0[0x38] + ((((i8)arg0[0x39]) - 1) * 7) + 1;
    arg0[0x27a] = n;
    t = *((i8 *)(arg0 + 0x27a));
    d.ones = (i8)__modsi3(t, 10);
    a = (i8)__divsi3(t, 10); d.tens = a;
    v = 20;
    if (a != 0) { a = 0; v = d.tens; }
    *((u16 *)(arg0 + 0x52)) = v;
    *((u16 *)(arg0 + 0x5a)) = d.ones;
  }
}
