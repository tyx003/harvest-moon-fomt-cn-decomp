#include "prelude.h"
#undef EC

i32 func_080AC3A4(u8 *arg0, i32 arg1)
{
  u8 *slot;
  u8 *rec;
  u8 *rec2;
  u8 *counter;
  int new_var;
  u8 *table;
  u8 *table2;
  u32 flag;
  u32 count;
  u16 index;
  i32 idx;
  slot = (arg0 + (66 * (arg1 * 2))) + 0xA0;
  flag = ((u32) (((~(*slot)) << 24) ^ 0)) >> 31;
  new_var = 13;
  if (flag)
  {
    idx = *((i8 *) slot);
    table2 = arg0 + 0xB78;
    rec2 = table2 + (idx * 12);
    return rec2[8];
  }
  counter = arg0 + 0xC14;
  count = *counter;
  if (count < new_var)
  {
    index = count;
    *counter = index + 1;
    table = arg0 + 0xB78;
    rec = table + (index * 12);
    if ((*((i8 *) (rec + 9))) != arg1)
    {
      rec[9] = arg1;
      rec[10] = flag;
    }
    if ((*((i8 *) slot)) != count)
    {
      *slot = count;
    }
    return rec[8];
  }
  return -1;
}
