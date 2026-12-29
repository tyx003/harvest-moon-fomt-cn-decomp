#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_08118A74[];
typedef struct { u8 pad[0x27C]; u8 flag; u8 pad2[0x1B]; u32 v; } V;
typedef struct { u8 pad[0x78]; V *p78; V *p7C; } Sub;
typedef struct { Sub *sub; i32 unk4, unk8, unkC, unk10; } S;
static inline i32 getV(V *p) { return p->v; }

i32 func_080CD410(S *arg0)
{
  V *a;
  i32 q2;
  u8 *t;
  i32 r;
  u8 *tbl;
  i32 cur;
  i32 limit;
  i32 idx;
  i32 flag;
  i32 v;
  i32 bound;

  a = arg0->sub->p78;
  cur = *(i32 *)((u8 *)a + 0x298);
  arg0->unkC = cur;
  q2 = (i32)arg0->sub->p7C;
  arg0->unk10 = (limit = getV((V *)q2) + 9);
  t = D_08118A74;
  idx = arg0->unk4;
  r = idx << 4;
  t = t + 8;
  tbl = t;
  do{v = *(i32 *)(tbl + r);}while(0);
  if (v <= 8)
  {
    if (v == 0)
    {
      flag = a->flag;
      q2 = idx;
      if (flag == 0)
        v = q2;
    }
    else
    {
      q2 = idx;
      if (v > cur)
      {
        bound = cur;
        do
        {
          if (bound <= 4)
            v = bound;
          else
            v = *((i32 *)((v << 4) + (u32)tbl));
        } while (v > bound);
      }
    }
    if (v == 4)
    {
      if (arg0->unk8 == arg0->unkC && arg0->unk8 > 4)
        v = arg0->unk8;
    }
  }
  else
  {
    if (v == 9)
    {
      flag = ((V *)q2)->flag;
      q2 = idx;
      if (flag == 0)
        v = 0;
    }
    else
    {
      q2 = idx;
      if (v > limit)
      {
        bound = limit;
        do
        {
          if (bound <= 13)
            v = bound;
          else
            v = *((i32 *)((v << 4) + (u32)tbl));
        } while (v > bound);
      }
    }
    if (v == 13)
    {
      if (arg0->unk8 == arg0->unk10 && arg0->unk8 > 13)
        v = arg0->unk8;
    }
  }
  if (v != q2)
  {
    arg0->unk8 = q2;
    arg0->unk4 = v;
  }
  return v;
}
