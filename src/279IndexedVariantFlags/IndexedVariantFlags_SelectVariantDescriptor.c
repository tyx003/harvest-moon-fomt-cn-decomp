#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_0810372C[];
extern u8 D_081070EC[];
extern u8 D_08107104[];
i32 *func_0809BF48(i32 *out, u32 *mask, u32 index, u8 flag)
{
  i32 present = 0;
  u32 v;
  u8 (*new_var)[];
  u8 x;
  u8 y;
  u8 *p;
  if (index <= 13)
  {
    i32 m = (i32) ((*mask) & (1 << (index & 31)));
    present = ((u32) ((-m) | m)) >> 31;
  }
  if (present)
  {
    if ((index == 13) && flag)
    {
      p = D_0810372C;
      p += 0x9c;
      x = p[8];
      y = p[9];
      v = (u32) D_08107104;
      goto common;
    }
    {
      u8 *e;
      u8 *f;
      u32 off;
      e = D_0810372C;
      off = (index * 3) << 2;
      f = e + 4;
      f += off;
      e += off;
      p = e;
      x = ((volatile u8 *) p)[8];
      y = ((volatile u8 *) e)[9];
      out[0] = *((u32 *) f);
      out[1] = x;
      out[2] = y;
    }
  }
  else
  {
    if ((index == 13) && flag)
    {
      p = D_0810372C;
      p += 0x9c;
      x = p[8];
      y = p[9];
      v = (u32) D_081070EC;
    }
    else
    {
      u8 *e;
      u32 off;
      new_var = &D_0810372C;
      e = *new_var;
      off = (index * 3) << 2;
      e += off;
      x = e[8];
      y = e[9];
      v = *((u32 *) e);
    }
    common:
    out[0] = v;

    out[1] = x;
    out[2] = y;
  }
  return out;
}
