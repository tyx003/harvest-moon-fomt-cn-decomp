#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 func_080D0692(i32, i32);
i16 func_08059510(u8 *o, i32 arg1)
{
  i32 i;
  u16 *p;
  u16 *lim;
  u16 *q;
  i32 res;
  u8 *new_var;
  u8 *base;
  i16 nv;
  *((u16 *) (o + 0x1100)) = 0;
  i = 0;
  lim = (u16 *) (o + 0x10EA);
  p = (u16 *) (o + 0x1136);
  do
  {
    if (i != (*((i16 *) lim)))
    {
      *((u16 *) (o + 0x1100)) = (u16) ((*((u16 *) (o + 0x1100))) + (*p));
    }
    p += 0x16;
    i++;
  }
  while (i <= 3);
  res = func_080D0692((*((i32 *) (o + 0x10F0))) - (((i16) (*((u16 *) (o + 0x1100)))) * 50), 50);
  if (res > 99)
  {
    res = 99;
  }
  q = (u16 *) (o + (*((i16 *) (o + 0x10EA))) * 44 + 0x1136);
  nv = *q;
  if (((*((i16 *) q)) == res) && (arg1 > 0))
  {
    nv = 0;
  }
  else
    if ((nv == 0) && (arg1 < 0))
  {
    nv = (u16) res;
  }
  else
  {
    i16 sv;
    sv = ((i16) nv) + arg1;
    nv = (u16) sv;
    if (sv > res)
    {
      nv = (u16) res;
    }
    if (((i16) nv) < 0)
    {
      nv = 0;
    }
  }
  new_var = o + ((*((i16 *) (o + 0x10EA))) * 44);
  *((u16 *) (new_var + 0x1136)) = nv;
  *((i16 *) (o + 0x1100)) += nv;
  *((i32 *) (o + 0x10F4)) = *((i32 *) (o + 0x10F0)) - *((i16 *) (o + 0x1100)) * 50;
  return nv;
}
