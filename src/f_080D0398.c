#include "prelude.h"
#undef EC

void func_080D0398(u32 a, u32 b)
{
  volatile u16 *const ime = (volatile u16 *)0x04000208;
  u16 old = *ime;

  *ime = 0;
  if (a != 0)
    *(volatile u16 *)0x04000134 = 0x8000;
  *(volatile u16 *)0x04000134 = 0xC000;
  if (b == 0)
    *(volatile u16 *)0x04000158 = 0;
  else
    *(volatile u16 *)0x04000158 = 0x30;
  (void)*(volatile u32 *)0x04000150;
  *(volatile u32 *)0x04000154 = 0;
  *(volatile u16 *)0x04000140 = 0x47;
  *(volatile u16 *)0x04000202 = 0x80;
  *ime = old;
}
