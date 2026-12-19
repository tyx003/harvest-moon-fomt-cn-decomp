#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern i32 func_080D0680(i32, i32);
extern i32 func_080D0688(i32, i32);
void func_0804EAAC(i32 value, u8 *dst, u32 minLen)
{
  u8 buf[11];
  u32 neg = ((u32) value) >> 31;
  u32 i = 0;
  i32 v = value;
  u32 j;
  u8 *p;
  u32 next;
  if (v < 0)
  {
    v = -v;
  }
  j = 1;
  do
  {
    p = &buf[i];
    *p = func_080D0688(v, 10) + 0x30;
    i = j;
    v = func_080D0680(v, 10);
    if (v <= 0)
    {
      break;
    }
    next = i + 1;
    j = next;
  }
  while (j <= 10);
  if (minLen != 0)
  {
    if (minLen < i)
    {
      i = minLen;
    }
    else
      if (minLen > i)
    {
      do
      {
        buf[i] = 0x20;
        i++;
      }
      while (minLen > i);
    }
  }
  if (neg)
  {
    buf[i++] = 0x2D;
  }
  j = 1;
  for (i = i - 1; i != (-j); i--)
  {
    *(dst++) = buf[i];
  }

  j = j;
  next = 0;
  *dst = next;
}
