#include "prelude.h"
#undef EC

void func_08050B18(void *obj, const char *txt);

void func_080B9FA8(u8 *self, i32 n)
{
  switch (n)
  {
  case 1:
    func_08050B18(*(void **)(self + 0x718), (const char *)0x0810763C);
    break;
  case 2:
    func_08050B18(*(void **)(self + 0x718), (const char *)0x0810766C);
    break;
  case 3:
    func_08050B18(*(void **)(self + 0x718), (const char *)0x0810771C);
    break;
  case 4:
    func_08050B18(*(void **)(self + 0x718), (const char *)0x08107788);
    break;
  case 5:
    func_08050B18(*(void **)(self + 0x718), (const char *)0x081077D0);
    break;
  }
}
