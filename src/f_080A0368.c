#include "prelude.h"
#undef EC

void *func_080A0368(void *p, i32 i) {
    switch (i) {
      default: return NULL;
      case 0x24: return (u8 *)p + (0xCF << 2);
      case 0x25: return (u8 *)p + (0xD8 << 2);
      case 0x26: return (u8 *)p + (0xE1 << 2);
      case 0x27: return (u8 *)p + (0xEA << 2);
      case 0x28: return (u8 *)p + (0xF3 << 2);
      case 0x29: return (u8 *)p + (0xFC << 2);
      case 0x2A: return (u8 *)p + (0x105 << 2);
    }
}
