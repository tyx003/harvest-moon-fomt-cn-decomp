#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_08075AD8(void *obj, u8 arg);
void func_080750F8(void *obj, i32 arg);
typedef struct 
{
  u32 a;
  u16 b;
  u16 c;
} Entry;
void *func_080707CC(u8 *obj, i32 arg1)
{
  volatile Entry tmp;
  volatile u16 *p;
  Entry **new_var;
  u32 *count;
  Entry *slot;
  u32 n;
  func_08075AD8(obj, 0);
  *((u32 *) (obj + 4)) = 0x080E6F6C;
  *((i32 *) (obj + 0x120)) = arg1;
  count = (u32 *) (obj + 0x124);
  *count = 0;
  p = (volatile u16 *) (&tmp);
  tmp.a = 0;
  p[2] = 0;
  tmp.a = 0;
  slot = (Entry *) (obj + 0x128);
  if (slot != 0)
  {
    *slot = tmp;
  }
  n = (*count) + 1;
  *count = n;
  new_var = &slot;
  tmp.a = 1;
  slot = (Entry *) count;
  if (n <= 9)
  {
    slot = (Entry *) (((u8 *) slot) + ((n * 8) + 4));
    if ((*new_var) != 0)
    {
      *slot = tmp;
    }
    (*count)++;
  }
  tmp.a = 2;
  {
    u32 *count2;
    u32 n3;
    count2 = (u32 *) (obj + 0x124);
    n3 = *count2;
    if (n3 <= 9)
    {
      slot = (Entry *) (((u8 *) count2) + ((n3 * 8) + 4));
      if (slot != 0)
      {
        *slot = tmp;
      }
      (*count2)++;
    }
  }
  *((i32 *) (obj + 0x178)) = 0;
  func_080750F8(obj, *((i32 *) (obj + 0x128)));
  return obj;
}
