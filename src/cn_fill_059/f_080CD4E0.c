#include "prelude.h"
#undef EC

extern u8 D_08118A74[];
typedef struct 
{
  u8 pad[0x27C];
  u8 flag;
  u8 pad2[0x1B];
  u32 v;
} V;
typedef struct 
{
  u8 pad[0x78];
  V *p78;
  V *p7C;
} Sub;
typedef struct 
{
  Sub *sub;
  i32 unk4;
  i32 unk8;
  i32 unkC;
  i32 unk10;
} S;
inline static i32 getV(V *p)
{
  return p->v;
}

i32 func_080CD4E0(S *arg0)
{
  i32 *new_var;
  i32 v;
  u8 *t;
  i32 r;
  u8 *new_var3;
  V *a;
  V *b;
  int new_var4;
  i32 cur;
  i32 limit;
  i32 new_var2;
  a = arg0->sub->p78;
  new_var4 = 0;
  new_var2 = (cur = getV(a));
  arg0->unkC = new_var2;
  b = arg0->sub->p7C;
  arg0->unk10 = (limit = getV(b) + 9);
  t = D_08118A74;
  r = arg0->unk4 << 4;
  t = t + 12;
  new_var3 = t;
  v = *(new_var = (i32 *) (new_var3 + r));
  if (v <= 8)
  {
    if (v == new_var4)
    {
      if (a->flag == new_var4)
      {
        v = 9;
      }
    }
    else
    {
      do
      {
      }
      while (new_var4);
      if (v > cur)
      {
        if (((new_var4, arg0))->unk4 != 17)
        {
          goto test1;
        }
        v = 1;
        goto done;
        loop1:
        v = *((i32 *) ((v << 4) + (u32) new_var3));

        test1:
        if (v <= 8)
        {
          goto loop1;
        }

      }
    }
  }
  else
    if (v == 9)
  {
    if (b->flag == new_var4)
    {
      v = new_var4;
    }
  }
  else
    if (v > limit)
  {
    if (limit > 13)
    {
      goto test2;
    }
    v = 1;
    goto done;
    loop2:
    v = *((i32 *) ((v << 4) + (u32) new_var3));

    test2:
    if (v > 8)
    {
      goto loop2;
    }

  }
  done:
  if ((v == 10) && (arg0->unk8 == 14))
  {
    v = 14;
  }

  if (v != arg0->unk4)
  {
    arg0->unk8 = arg0->unk4;
    arg0->unk4 = v;
  }
  return v;
}
