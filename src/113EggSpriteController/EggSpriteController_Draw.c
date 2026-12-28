#define EggSpriteController_Draw func_08037B08
#include "prelude.h"
#include "gbaio.h"

typedef i32 (*DrawFn9)(i32, i32, i32, i32, u32, void *, u32, i32, void *);
inline static i32 Draw9(u64 fn, i32 a, i32 b, i32 c, i32 d, u32 e, void *f, u32 g, i32 h, void *i)
{
  return ((DrawFn9)(u32)fn)(a, b, c, d, e, f, g, h, i);
}

void func_080A4244(void *, i32, void *);
void func_080A437C(void *, void *, i32);
typedef struct 
{
  u32 a00;
  u32 a04;
  i32 a08;
  u16 a0C;
  u8 pad[0x48 - 14];
  u8 flag;
} Sub8;
typedef struct 
{
  i16 *pos;
  u32 f04;
  u32 f08;
  u32 f0C;
  i32 f10;
  u16 f14;
  u8 pad[24];
  u8 *f30;
} Obj;
void EggSpriteController_Draw(Obj *obj, i16 *ev)
{
  u64 fn = (MEM_IWRAM + 0x4DC);
  i16 *p = obj->pos;
  i32 dx = p[5] - ev[6];
  i16 y = p[7];
  i32 dy = y - ev[7];
  i32 x = *((i32 *) ev);
  i32 z = *((i32 *) (((u8 *) ev) + 8));
  volatile i32 e0 = x;
  volatile i32 e8 = z;
  i32 w = 0x8000 - y;
  Sub8 *p8 = (Sub8 *) (((u8 *) obj) + 8);
  u8 *p30 = ((u8 *) obj) + 0x30;
  u32 a08 = obj->f08;
  i32 res;
  {
    i32 f = obj->f10;
 do { if (((-f) | f) < 0) { u16 h = p8->a0C; u8 *p18 = ((u8 *) obj) + 24; res = Draw9(fn, z, dx, dy, 0xAA, w, p30, a08, h, p18); } else { res = 0 * 0; } } while (0);
  }
  if (res)
  {
    u8 *flag = ((u8 *) p8) + 0x48;
    if (*flag)
    {
      i32 q = e0;
      func_080A4244(p8, q, p30 + 8);
      func_080A437C(p8, p30 + 16, 1);
      do{do{do{do{do{*flag = 0;}while(0);}while(0);}while(0);}while(0);}while(0);
    }
  }
}
