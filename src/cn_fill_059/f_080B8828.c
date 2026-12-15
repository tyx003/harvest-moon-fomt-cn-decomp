#include "prelude.h"
#undef EC

typedef struct
{
  i16 a;
  i16 b;
  i16 c;
  i16 d;
  i16 e;
  i32 f;
  u8 g;
  u8 h;
  i32 i;
  u8 j;
} Rec;
extern void *func_080005D4(u32);
extern void func_08000608(void *);
extern void *func_0805E568(u8 *, u8 *, i32, i32);
extern void func_0805E5A4(void *, u16);
extern u16 func_080B87E0(u8 *, i32, i32, u8);
inline static Rec *init(Rec *p)
{
  u8 z = 0;
  p->a = 0;
  p->b = 0;
  p->c = 0;
  p->d = 0;
  p->e = 0;
  p->f = 0;
  p->g = z;
  p->h = z;
  p->i = 0;
  p->j = z;
  return p;
}

void func_080B8828(u8 *p, u8 idx)
{
  i32 hundred;
  i32 off;
  i32 k;
  u8 *new_var;
  i32 x;
  i32 y;
  u8 **new_var2;
  i32 shift;
  u8 *a;
  void *v;
  void *old;
  void **slot1;
  void **slot2;
  void **slot3;
  Rec *rec;
  void *sel;
  v = func_0805E568(func_080005D4(20), *((u8 **) (p + 0x77C)), 0, hundred = 256);
  off = idx * 4;
  slot1 = (void **) (off + (u32) p);
  k = 0x7A4;
  slot1 = (void **) (((u8 *) slot1) + k);
  if (v != (*slot1))
  {
    func_08000608(*slot1);
  }
  *slot1 = v;
  rec = init(func_080005D4(28));
  slot2 = (void **) (off + (u32) p);
  slot2 = (void **) (((u8 *) slot2) + 0x7AC);
  old = *slot2;
  off += (i32) p;
  new_var2 = &a;
  if (rec != old)
  {
    func_08000608(old);
  }
  *slot2 = rec;
  slot3 = (void **) (off + k);
  sel = *slot3;
  shift = idx << 6;
  a = p;
  a += 0x6C;
  a += shift;
  x = *((i32 *) (*new_var2));
  a = p;
  a += 0x74;
  a += shift;
  y = *((i32 *) a);
  func_0805E5A4(sel, func_080B87E0(p, x, y, idx));
  new_var = ((u8 *) (*slot3)) + 16;
  *((u16 *) new_var) = hundred;
}
