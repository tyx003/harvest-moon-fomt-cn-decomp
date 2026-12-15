#include "prelude.h"
#undef EC

i32 func_080088D4(void);
void func_08008B74(void *p, i32 n);
void func_080C779C(u8 *arg0)
{
  u8 *p;
  i32 off;
  i32 v;
  if (func_080088D4() & 8)
  {
    func_08008B74(arg0 + 0x81C, 0xB8);
    switch (*((i32 *) (arg0 + 0x8A4)))
    {
      case 0:
        *((i32 *) (arg0 + 0x8A4)) = 1;
        off = 0x5F0;
        p = *((u8 **) (arg0 + off));
        *((u16 *) (p + 0x10)) = 0;
        off -= 0x50;
        p = *((u8 **) (arg0 + off));
        *((u16 *) (p + 0x10)) = 0;
        off = 0x728;
        p = *((u8 **) (arg0 + off));
        *((u16 *) (p + 0x10)) = 0;
        break;

      case 1:
        *((i32 *) (arg0 + 0x8A4)) = 0;
        off = 0x5F0;
        p = *((u8 **) (arg0 + off));
        v = 0x100;
        *((u16 *) (p + 0x10)) = v;
        off -= 0x50;
        p = *((u8 **) (arg0 - (-off)));
        *((u16 *) (p + 0x10)) = v;
        off = 0x728;
        p = *((u8 **) (arg0 + off));
        *((u16 *) (p + 0x10)) = v;
        break;

    }

  }
}
