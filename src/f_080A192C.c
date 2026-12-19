#include "prelude.h"
#undef EC

typedef struct __attribute__((packed,aligned(2))) { u8 pad[7]; u16 f0:3; u16 f1:3; u16 f2:3; u16 f3:3; u16 f4:3; u16 f5:3; u16 f6:3; u16 f7:3; u16 f8:3; u16 f9:3; u16 f10:3; u16 f11:3; u16 f12:3; u16 f13:3; u16 f14:3; } Fields;
u32 func_080A192C(Fields *p, u32 op)
{
  u32 r = 0;
  if (op > 0x5F)
  {
    switch (op)
    {
      case 0x60:
        r = p->f0;
        break;

      case 0x61:
        r = p->f1;
        break;

      case 0x62:
        r = p->f2;
        break;

      case 0x63:
        r = p->f3;
        break;

      case 0x64:
        r = p->f4;
        break;

      case 0x65:
        r = p->f5;
        break;

      case 0x66:
        r = p->f6;
        break;

      case 0x67:
        r = p->f7;
        break;

      case 0x68:
        r = p->f8;
        break;

      case 0x69:
        r = p->f9;
        break;

      case 0x6A:
        r = p->f10;
        break;

      case 0x6B:
        r = p->f11;
        break;

      case 0x6C:
        r = p->f12;
        break;

      case 0x6D:
        r = p->f13;
        break;

      case 0x6E:
        r = p->f14;
        break;

    }

  }
  return r;
}
