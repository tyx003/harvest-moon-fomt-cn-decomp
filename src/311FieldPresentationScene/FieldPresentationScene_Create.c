#include "prelude.h"
#undef EC

typedef struct F
{
  void *p;
  i32 aux;
  void **ref;
  void *saved;
} F;
i32 func_080005D4(i32);
i32 func_080CF3AC(i32);
void *func_080AC424(i32, i32 *);
void func_080D30CC(void *, i32, void *);
void *func_080AD15C(void **out)
{
  F f;
  void *p;
  void **new_var;
  void *q;
  f.aux = func_080CF3AC(func_080005D4(0x1E4));
  p = func_080AC424(func_080005D4(0x1038), &f.aux);
  f.p = p;
  f.ref = &f.p;
 do { } while (0);
  f.saved = p;
  *((void * volatile *) ((((u8 *) f.ref) + ((u32) p)) - ((u32) f.saved))) = 0;
  *out = p;
  q = *((void * volatile *) (&f.p));
  if (q)
  {
    new_var = *((void ***) q);
    func_080D30CC(q, 3, new_var[2]);
  }
  return out;
}
