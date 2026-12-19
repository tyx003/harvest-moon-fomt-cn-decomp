#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void func_0804E81C(void *, u16, u32, u32, u16, i32);
i32 func_08083BC8(void *obj, i32 kind)
{
  i32 n = 11;
  i32 i = 4;
  unsigned int new_var;
  i32 old;
  i32 off;
  i32 k;
  u32 count;
  u8 *start;
  u8 *end;
  u8 *p;
  u8 *stop;
  count = (u32) obj;
  count += 32;
  start = (u8 *) obj;
  start += 36;
  end = (u8 *)count + (((*((i32 *) (((u8 *) obj) + 32))) << 4) + 4);
  new_var = 11;
  stop = end;
  p = start;
  do { old = *((volatile i32 *) count); } while (0);
  if (p != stop) do { p += 16; } while (p != stop);
  p = start; stop = end;

  *((i32 *) count) = old - ((stop - p) >> 4);
  switch (kind)
  {
    case 8:
      n = new_var;
      break;

    case 9:
      n = 14;
      break;

    case 10:
      n = 17;
      break;

  }

  count = (n * 36) + 208;
  k = 2;
  do
  {
    { u8 *q = *((u8 **) ((*((u8 **) (((u8 *) obj) + 28))) + 24));
    func_0804E81C(4 + (q + (i << 6)), count, 18, 2, 0, 32); }
    i += 2;
    count += 36;
  }
  while ((--k) >= 0);
  return i;
}
