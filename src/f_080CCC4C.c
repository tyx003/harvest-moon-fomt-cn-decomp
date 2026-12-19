#include "prelude.h"
#include "gbaio.h"
#undef EC

extern u32 D_08118A44[];
void func_080CA520(void *, i32);
void func_080CA670(void *, void *, int, int, int, int, int);
void func_080CA6FC(void *, i32, void *, int, int, int);
inline static void *tile(u8 *pos, int base)
{
  int y;
  int x;
  y = pos[1] << 6;
  x = pos[0] * 2;
  x += base;
  return (void *) (y + x);
}

void func_080CCC4C(void *arg0, u32 arg1)
{
  u32 pos;
  u32 t;
  u8 b;
  func_080CA520(((u8 *) arg0) + 0x280, arg1);
  pos = *D_08118A44;
  t = pos + 0xF;
  b = (u8) t;
  pos = (pos & 0xFFFFFF00) | b;
  func_080CA670(arg0, tile((u8 *) (&pos), (MEM_VRAM + 0xF080)), 0x54, 2, 1, 0, 0x20);
  if (arg1 > 1)
  {
    func_080CA6FC(arg0, arg1, tile((u8 *) (&pos), (MEM_VRAM + 0xF082)), 0x20, 0, 0x20);
  }
}
