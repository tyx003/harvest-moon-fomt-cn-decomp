#include "prelude.h"
#include "gbaio.h"
#undef EC

void func_080D0398(u32 a, u32 b)
{
  volatile u16 *const ime = &REG_IME;
  u16 old = *ime;

  *ime = 0;
  if (a != 0)
    REG_RCNT = 0x8000;
  REG_RCNT = 0xC000;
  if (b == 0)
    REG_JOYSTAT = 0;
  else
    REG_JOYSTAT = 0x30;
  (void)REG_JOY_RECV;
  REG_JOY_TRANS = 0;
  REG_JOYCNT = 0x47;
  REG_IF = 0x80;
  *ime = old;
}
