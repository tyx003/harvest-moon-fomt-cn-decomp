#include "prelude.h"
#undef EC

extern i32 func_0800C6B8();
extern void *func_0800C874();
extern u8 *func_0809AC2C();
extern u8 func_0809AC60();
extern void func_0809ACA4();
extern void func_080B36C4();
extern void func_080BC2CC();
extern void func_080BC2F4();
extern u8 func_080BC324();
extern void func_080BC330();
extern void sub_080D3960();
extern void func_080D314C();
extern u32 func_080D3330();
typedef struct 
{
  void **slot;
  void *value;
} T;
inline static u32 *minp(u32 *a, u32 *b)
{
  u32 *pick = a;
  if ((*a) > (*b))
    pick = b;
  return pick;
}

typedef struct
{
  void *old;
  u8 item[20];
  u8 other[8];
} Frame;
typedef struct { u32 a, b; } Pair;
static inline void Mk(T *r, void **s, void *v, void *z) { r->slot = s; r->value = v; *r->slot = z; }
#define DTOR(x) { void *x_ = (x); if (x_ != 0) { void **vt = *((void ***) x_); ((void (*)(void *, i32)) vt[2])(x_, 3); } }
void **func_080A31E0(void **out, u8 *state)
{
  Frame f;
  u32 *selected;
  void *entry;
  u8 *name;
  u32 length;
  u8 *owner;
  void *p;
  i32 zero; i32 check; i32 probe;
  u32 raw; u32 val;
  u8 *base;
  u8 *item;
  u8 *other;
  T t0; T t1; u32 pa; u32 pb; T t2;
  check = func_0800C6B8((*((u8 **) (state + 8))) + 0x410);
  if (check == -1)
  {
    {void *p0 = *((void **) (state + 4)); *((void **) (state + 4)) = 0; f.old = p0; Mk(&t0, &f.old, p0, 0); *out = p0;}
    goto done;
  }
  entry = func_0800C874((*((u8 **) (state + 8))) + 0x410, check);
  if (entry == 0)
  {
    {void *p1 = *((void **) (state + 4)); *((void **) (state + 4)) = entry; f.old = p1; Mk(&t1, &f.old, p1, entry); *out = p1;}
  done:
    DTOR(f.old)
    return out;
  }
  item = f.item;
  func_080B36C4(item);
  base = *((u8 **) (state + 8));
pa = 200; raw = base[0x10]; pb = ((raw >> 3) * 7) + ((raw << 29) >> 29); selected = minp(&pa, &pb);
  {u32 v = *selected; do{do{zero = 0;}while(0);}while(0); item[16] = v;}
  name = func_0809AC2C(entry);
  length = func_080D3330(name);
  if (length > 12)
  {
    length = 12;
  }
  func_080D314C(item, name, length);
  item[length] = zero;
  item[17] = func_0809AC60(entry);
  other = f.other;
  func_080BC2CC(other, item);
  func_080BC330(&f.old, other);
  DTOR(f.old)
  if (func_080BC324(other))
  {
    func_0809ACA4(entry);
  }
  owner = *((u8 **) (state + 4));
  owner[12] = func_080BC324(other);
  {void *p2 = *((void **) (state + 4)); *((void **) (state + 4)) = (void *) zero; f.old = p2; Mk(&t2, &f.old, p2, (void *) zero); *out = p2;}
  DTOR(f.old)
  func_080BC2F4(other, 2);
  return out;
}
