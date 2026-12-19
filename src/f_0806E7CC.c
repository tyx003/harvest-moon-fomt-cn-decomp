#include "prelude.h"
#include "gbaio.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

inline static u32 Add(u32 a, u32 b)
{
  return a + b;
}

extern void *func_080CFA7C(i32);
extern void *func_080D3378(i32);
extern void func_080D07E4(const void *, void *);
extern void func_080CFAE4(void *);
typedef struct 
{
  u16 *head;
  u16 *cap;
  u32 mode;
  u16 fill;
} VecInner;
typedef struct 
{
  u16 *begin;
  u16 *end;
  VecInner inner;
} Vec;
inline static void *Allocate(u32 bytes)
{
  void *p = func_080CFA7C(bytes);
  if (p == 0)
  {
    p = func_080D3378(bytes);
  }
  return p;
}

inline static u16 *FillN(u16 *first, const u16 *x, u32 n)
{
  for (; n != 0; n--, first++)
  {
    *first = *x;
  }

  return first;
}

inline static void Deallocate(void *p)
{
  if (p != 0)
  {
    func_080CFAE4(p);
  }
}

void func_0806E7CC(u32 unused, u32 mapBase, const void *src)
{
  Vec v;
  u32 new_var2;
  u8 *p;
  VecInner *in;
  u16 *x;
  u16 *buf;
  u16 *src2;
  u16 *saved;
  u32 y;
  u16 *new_var;
  u32 y1;
  u32 x2;
  u32 row;
  u32 dst;
  if (src != NULL)
  {
    p = (u8 *) (&v);
    v.begin = NULL;
    v.end = NULL;
 if (0) { }
    in = &v.inner;
    in->cap = NULL;
    buf = Allocate(0x1600);
    v.begin = buf;
    v.end = buf;
    v.inner.cap = buf + 0xB00;
    x = &v.inner.fill;
    *x = 0;
    *((u16 **) (p + 4)) = FillN(buf, &v.inner.fill, 0xB00);
    func_080D07E4(src, ((0, v)).begin);
    src2 = v.begin;
    y = 0;
    saved = src2;
    do
    {
      x2 = 0;
      row = y >> 5;
      y1 = y + 1;
      row *= 2;
      new_var2 = row;
      y &= 0x1F;
      do
      {
        dst = Add(MEM_VRAM, y << 6);
        do
        {
          *((u16 *) (Add(((new_var2 + (x2 >> 5)) + mapBase) << 11, dst) + ((x2 & 0x1F) << 1))) = *(new_var = src2);
          src2++;
          x2++;
        }
        while (x2 <= 0x3F);
      }
      while (0);
      y = y1;
    }
    while (y <= 0x2B);
    Deallocate(saved);
  }
}
