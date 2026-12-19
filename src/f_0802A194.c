#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u16 func_0800DCC0(i32);
i32 func_0800DCE8(i32);
i32 func_0800DD1C(i32);
i32 func_0800DD8C(i32);
void func_08031F44(void *, u16);
void func_0805E594(void *, i32, u16);
i32 func_080D30C8(void *, void *);
void func_080D30D0(void *, i32, i32, i32);
static inline u8 *inline_fn(void *arg0, int arg1)
{
  return ((u8 *) arg0) + arg1;
}

void func_0802A194(void *object, i32 arg1)
{
  void *arg0 = object;
  u8 *p;
  u8 *q;
  i32 z;
  i32 one;
  i32 r1v;
  void *r5;
  u16 u;
  i32 val;
  i32 v2;
  void *a;
  u8 *new_var;
  void *b;
  void *c;
  p = inline_fn(arg0, 164);
  z = 0;
  one = 1;
  *p = one;
  p -= 28;
  *p = one;
  p[1] = z;
  r1v = 168;
  r1v = r1v << 13;
  *((i32 *) (p + 4)) = z;
  *((i32 *) (p + 8)) = z;
  *((i32 *) (p + 20)) = r1v;
  r5 = *((void **) inline_fn(arg0, 16));
  if (r5)
  {
    u = func_0800DCC0(arg1);
    a = *((void **) r5);
    b = *((void **) a);
    c = *((void **) b);
    val = func_080D30C8(b, *((void **) inline_fn(c, 100)));
    func_0805E594(inline_fn(r5, 180), val, u);
    q = inline_fn(r5, 200);
    *q = one;
    q += 2;
    *q = z;
    q += 1;
    *q = one;
  }
  r5 = *((void **) inline_fn(arg0, 20));
  v2 = func_0800DCE8(arg1);
  new_var = inline_fn(r5, 100);
  func_080D30D0(object, v2, func_0800DD1C(arg1), *((i32 *) new_var));
  if (func_0800DD8C(arg1) == 0)
  {
    *((u8 *) inline_fn(arg0, 60)) = 54;
  }
  else
  {
    *((u8 *) inline_fn(object, 60)) = 55;
  }
  *((u8 *) inline_fn(object, 192)) = 1;
  func_08031F44(object, 326);
}
