/* HMcn semantic names: generated ABI aliases */
#define FieldObjectAndCollision_TryDecodeFieldCellPosition func_0801BF2C
#include "prelude.h"

i32 D_0809D2D8(u8 *p);
i32 D_0809D2DC(u8 *p);
i32 D_0809D2F0(u8 *p);
i32 FieldObjectAndCollision_TryDecodeFieldCellPosition(u8 *obj, u8 *in, u16 *out)
{
  i32 result = 0;
  u8 *func_0801BF2C;
  i32 v;
  i32 x;
  i32 y;
  i32 t;
  i32 m;
  i32 c;
  i32 hx;
  i32 hy;
  if ((((((u32) (*((u16 *) in))) << 22) >> 22) - 0x34) > 0x1FF)
  {
    goto end;
  }
  func_0801BF2C = (*((u8 **) (obj + 0x1038))) + 0x2E58;
  {
    i32 lo;
    i32 hi;
    lo = in[1] >> 2;
    hi = *((u16 *) (in + 2));
    hi &= 0x3FF;
    hi <<= 6;
    hi |= lo;
    x = hi;
  }
  t = (i16) x;
  if (t < 0)
  {
    t += 7;
  }
  x = t >> 3;
  {
    i32 lo;
    i32 hi;
    lo = in[3] >> 2;
    hi = *((u16 *) (in + 4));
    hi &= 0x3FF;
    hi <<= 6;
    hi |= lo;
    y = hi;
  }
  t = (i16) y;
  if (t < 0)
  {
    t += 7;
  }
  y = t >> 3;
  v = D_0809D2D8(func_0801BF2C);
  switch (v)
  {
    case 0:
      m = 2;
      c = 7;
      break;
    case 1:
      m = 2;
      c = 7;
      break;
    case 2:
      m = 2;
      c = 7;
      break;
    case 3:
      m = 2;
      c = 7;
      break;
    case 4:
    default:
      m = 2;
      c = 7;
      break;
  }
  if (((u32) x) < ((u32) m))
  {
    goto end;
  }
  if (((u32) y) < ((u32) c))
  {
    goto end;
  }
  if (((u32) ((D_0809D2DC(func_0801BF2C) * 2) + m)) <= ((u32) x))
  {
    goto end;
  }
  if (((u32) (c + (D_0809D2F0(func_0801BF2C) * 2))) <= ((u32) y))
  {
    goto end;
  }
  hx = ((u32) (x - m)) >> 1;
  hy = ((u32) (y - c)) >> 1;
  out[0] = (hx * 2) + m;
  out[1] = c + (hy * 2);
  out[2] = hx;
  out[3] = hy;
  result = 1;
  end:
  return result;
}
