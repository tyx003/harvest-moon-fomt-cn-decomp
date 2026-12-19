#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct { u8 b[32]; } Tile;
extern "C" u8 D_084E03EC[];
extern "C" void *func_080D314C(void *, const void *, u32);
extern "C" void *func_080D323C(void *, i32, u32);
extern "C" u32 func_080D0692(u32, u32);
extern "C" u32 func_080D0706(u32, u32);
typedef struct {
  u8 pad[0x104];
  Tile tiles[4];
  u8 pad2[0x18C - 0x184];
  u8 dirty;
} ClockGfx;
static inline void SetTile(ClockGfx *g, i32 i, const void *src)
{
  func_080D314C(&g->tiles[i], src, sizeof(Tile));
  g->dirty = 1;
}
extern "C" void func_0803CE00(u8 **arg0, i32 arg1, u32 arg2)
{
  u8 *obj = *arg0;
  i32 a, b;
  u8 v[32];
  u8 *flag;
  a = func_080D0692(arg1, 10);
  b = func_080D0706(arg1, 10);
  if (a > 0)
  {
    u8 *src;
    src = D_084E03EC + a * 32;
    func_080D314C(obj + 0xC4, src, 32);
    flag = obj + 0x18C;
    *flag = 1;
  }
  else
  {
    func_080D323C(v, 0, 32);
    func_080D314C(obj + 0xC4, v, 32);
    flag = obj + 0x18C;
    *flag = 1;
  }
  {
    u8 *src;
    src = D_084E03EC + b * 32;
    func_080D314C(obj + 0xE4, src, 32);
  }
  obj[0x18C] = 1;
  {
    u8 *src = D_084E03EC + (arg2 + 21) * 32;
    func_080D314C(obj + 0x1E8, src, 32);
  }
  obj[0x2B0] = 1;
}
extern "C" void func_0803CEA4(ClockGfx **a, u32 hour)
{
  ClockGfx *g = *a;
  Tile blank;
  u32 h;
  i32 tens;
  i32 ones;
  i32 ampm;
  ampm = 30;
  if (hour < 12)
    ampm = 28;
  SetTile(g, 0, &((Tile*)D_084E03EC)[ampm]);
  h = hour;
  if (h >= 12)
    h -= 12;
  tens = func_080D0692(h, 10);
  ones = h % 10;
  if (tens > 0)
    SetTile(g, 2, &((Tile*)D_084E03EC)[tens]);
  else
  {
    func_080D323C(&blank, 0, sizeof(Tile));
    SetTile(g, 2, &blank);
  }
  SetTile(g, 3, &((Tile*)D_084E03EC)[ones]);
}
