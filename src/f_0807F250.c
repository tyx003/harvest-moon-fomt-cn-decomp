#include "prelude.h"
#undef EC
extern u8 D_080E4E68[];
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define HZ(x) (((u32)(u16)(u32)(x))>>16)
typedef struct 
{
  u16 x;
  u16 y;
  u32 size;
  u32 a;
  u32 b;
} E16;
typedef struct 
{
  u32 w;
  u16 h;
} P8;
typedef struct 
{
  P8 p[4];
} R32;
inline static void initp(P8 *p)
{
  p->w = 0;
  p->h = 0;
}

inline static void *clearvec(u8 *v, void **owner)
{
  E16 *first = (E16 *) (v + 4);
  E16 *end = (E16 *) (v + (((*((u32 *) v)) * 16) + 4));
  E16 *cur = first;
  u32 n = *((u32 *) v);
  void *o = *owner;
  while (cur != end)
    cur++;

  *((u32 *) v) = n - (end - first);
  return o;
}

typedef struct 
{
  void *obj;
  u8 *seq;
  u32 a;
  u16 index;
  u8 rest[6];
} AnimX;
typedef struct 
{
  u16 a;
  u16 b;
  u16 c;
  u16 d;
  u16 e;
  u32 f;
  u8 g;
  u8 h;
  u32 i;
  u8 j;
} Z28;
typedef struct 
{
  i32 id;
  i32 value;
} PairX;
extern PairX D_080FDBF0[];
extern u8 D_083ED9FC[];
void func_0805E410(void *, void *);
void func_0805E568(void *, void *, i32, i32);
inline static void makeanim(AnimX *a, void *r)
{
  func_0805E568(a, r, 0, 256);
}

void func_0805E5A4(void *, u16);
void func_0800DB0C(void *, i32);
u16 func_0800DB40(void *);
void func_0800DF30(void *, i32);
u16 func_0800DF64(void *);
void func_08075A30(void *);
inline static i32 small(i32 k)
{
  return k <= 2;
}

void func_080D314C(void *, void *, i32);
void func_0804EB50(i32, void *, u32, i32, i32);
void func_0804E81C(void *, i32, i32, i32, i32, i32);
typedef struct 
{
  u8 bytes[3];
  u8 last;
} __attribute__((aligned(4))) TargetFn;
i32 func_080D30D0(void *, void *, u16, TargetFn);
inline static void callF(R32 *out, void *m, u16 k, TargetFn *fn)
{
  func_080D30D0(out, m, k, *fn);
}
static inline i32 *inline_fn(u8 *arg0)
{
  return (i32 *) arg0;
}
static inline u32 inline_fn2(u32 *arg0)
{
  return *arg0;
}

i32 func_0807F250(u8 *p)
{
  E16 entry;
  u8 *new_var2;
  int new_var3;
  u32 *new_var;
  u8 resource[48];
  u16 pos[2];
  AnimX anim;
  AnimX *new_var4;
  u32 new_var5;
  Z28 zero;
  volatile u8 flag;
  R32 bounds;
  R32 tmp;
  u8 item;
  u8 other;
  PairX pair;
  int new_var6;
  u32 i;
  u32 *count;
  u32 row;
  E16 *dst;
  PairX *new_var7;
  i32 *slot;
  u16 seq;
  i32 kind;
  PairX *pp;
  AnimX *ap;
  R32 *tp;
  u32 x;
  u8 *v;
  u32 c;
  u32 t;
  u32 c1;
  entry.size = 16;
  row = 4;
  func_0805E410(resource, D_083ED9FC);
  new_var5 = (u32) (&tmp);
  pos[0] = 0;
  pos[1] = 0;
  makeanim(&anim, resource);
  zero.a = 0;
  zero.b = 0;
  zero.c = 0;
  zero.d = 0;
  zero.e = 0;
  zero.f = 0;
  zero.g = 0;
  zero.h = 0;
  zero.i = 0;
  zero.j = 0;
  flag = 0;
  initp(&bounds.p[0]);
  initp(&bounds.p[1]);
  initp(&bounds.p[2]);
  initp(&bounds.p[3]);
  {
    E16 *first;
    E16 *last;
    E16 *end;
    E16 *cur;
    u32 n;
    void *o;
    u32 z;
    c1 = (u32) p;
    c1 += 32;
    first = (E16 *) (p + 36);
    new_var6 = 4;
    do{do{do{do{last = (E16 *) (((u8 *) c1) + (((*((u32 *) (p + 32))) << 4) + new_var6));}while(0);}while(0);}while(0);}while(0);
    z = 0;
    new_var = (u32 *) c1;
    do
    {
      end = last;
      { E16 *f; u32 hz = HZ(p); f = first; if (hz) { f = (E16 *) c1; }  cur = f; }
      do
      {
        n = *new_var;
      }
      while (0);
      o = *((void **) (p + 28));
      if (cur != end)
      {
        do
        {
          cur++;
        }
        while (cur != end);
      }
      cur = first;
    }
    while (0);
    end = last;
    *((u32 *) c1) = (n - (end - cur)) + z;
    func_08075A30(o);
  }
  i = new_var5;
  i = 0;
  x = (u32) (&tmp);
  {
    u32 *c0 = (u32 *) (p + 676);
    if (i < (*c0))
    {
      c0 = 0;
      count = (u32 *) (p + 676);
      pp = &pair;
      slot = inline_fn(p + 680);
      ap = &anim;
      tp = (R32 *) x;
      do
      {
        do
        {
          entry.x = row * 8;
        }
        while (0);
        kind = inline_fn2(slot);
        new_var7 = &(*((PairX *) ((kind << 3) + ((u32) D_080FDBF0))));
        *pp = *new_var7;
        if (!small(kind))
        {
          func_0800DB0C(&item, pp->id);
          seq = func_0800DB40(&item);
        }
        else
        {
          func_0800DF30(&other, pp->id);
          seq = func_0800DF64(&other);
        }
        new_var4 = ap;
        func_0805E5A4(new_var4, seq);
        {
          void *m = anim.obj;
          u8 *vt = *((u8 **) m);
          callF(tp, m, *((u16 *) (anim.seq + (ap->index << 2))), (TargetFn *) (vt + 16));
        }
        t = (u32) tp;
        func_080D314C((void *) t, (void *) t, 32);
        bounds = *((R32 *) t);
        entry.a = (*(bounds.p + 1)).w;
        entry.b = (*(&bounds.p[2])).w;
        c = (u32) p;
        c += 32;
        if (inline_fn2((u32 *) (p + 32)) <= 39)
        {
          dst = (E16 *) (((u8 *) c) + ((inline_fn2((u32 *) (p + 32)) * 16) + new_var6));
          if (dst)
          {
            *dst = entry;
          }
          ++(*((u32 *) (p + 32)));
        }
        {
          u8 *b = *((u8 **) ((*((u8 **) (p + 28))) + 24));
          u8 *d = (b + (row << 6)) + 50;
          func_0804EB50(pp->value, d, 160, 0, 32);
        }
        func_0804E81C(((*((u8 **) ((*((u8 **) (p + 28))) + 24))) + (row << 6)) + 52, 32, 2, 2, 0, 32);
        row += 2;
        t = 0;
        slot++;
        do
        {
          i++;
        }
        while (0);
      }
      while (i < inline_fn2(count));
    }
  }
  *((void **) resource) = D_080E4E68;
  c = 0;
  c1 = 0;
  return row;
}
