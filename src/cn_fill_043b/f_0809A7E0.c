#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  i32 a;
  i32 b;
} E0809ADD8;
void func_0809A7E0(u8 *arg0)
{
  volatile E0809ADD8 tmp;
  u8 *beg;
  u8 *early;
  i32 flag;
  u32 count;
  u32 initial;
  u32 *ctl;
  u8 *from;
  E0809ADD8 *dstBase;
  E0809ADD8 *src;
  E0809ADD8 *dst;
  i32 n;
  early = arg0 + 8;
  flag = 0;
  initial = *((i32 *) early);
  if (initial == 0)
  {
    flag = 1;
  }
  if (flag == 0)
  {
    u32 *q;
    u32 old = *((u32 *) (arg0 + 0x120));
    u32 *p = (u32 *) (early + (((initial - 1) * 8) + 4));
    if (old < (*p))
    {
      *((u32 *) (arg0 + 0x120)) = *p;
    }
    q = (u32 *) (arg0 + 0x124);
    old = *q;
    p = (u32 *) (early + ((((*((i32 *) early)) - 1) * 8) + 4));
    if (old < p[1])
    {
      *q = p[1];
    }
  }
  beg = arg0 + 8;
  count = *((i32 *) (arg0 + 8));
  if (count > 0x1D)
  {
    ctl = (u32 *) beg;
    dstBase = (E0809ADD8 *) (arg0 + 0xC);
    do
    {
      if (count != 0)
      {
        E0809ADD8 *e = (E0809ADD8 *) (beg + ((count * 8) + 4));
        from = arg0 + 0x14;
        if (from != ((u8 *) e))
        {
          src = (E0809ADD8 *) from;
          dst = dstBase;
          n = e - src;
          if (n > 0)
          {
            do
            {
              *dst = *src;
              src++;
              dst++;
              n--;
            }
            while (n > 0);
          }
        }
        *ctl -= 1;
      }
      count = *((i32 *) (arg0 + 8));
    }
    while (count > 0x1D);
  }
  tmp.a = 0;
  tmp.b = 0;
  if (count <= 0x1D)
  {
    E0809ADD8 *e = (E0809ADD8 *) (beg + ((count * 8) + 4));
    if (e != NULL)
    {
      *e = tmp;
    }
    *((i32 *) (arg0 + 8)) += 1;
  }
}
