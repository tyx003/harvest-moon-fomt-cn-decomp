#include "prelude.h"

extern i32 _call_via_r1(void *, i32);
extern i32 _call_via_r1(void *a, i32 fn);
typedef struct 
{
  u8 pad0[0x3C];
  u8 a;
  u8 b;
  u8 c;
  u8 padc;
  u16 d;
} Obj;
i32 func_0803570C(Obj *p)
{
  u8 *q;
  u8 *r6;
  int new_var2;
  u8 *r7;
  u16 *new_var;
  u8 *r5;
  u32 i;
  u32 h;
  i32 v;
  u32 w;
  i32 res;
  i32 dv;
  u8 *obj;
  if ((_call_via_r1(p, *((i32 *) ((*((u8 **) (((u8 *) p) + 0x14))) + 0x28))) << 24) == 0)
  {
    q = *((u8 **) (((u8 *) p) + 0x38));
    if (q != 0)
    {
      r6 = *((u8 **) ((*((u8 **) (q + 8))) + (p->a * 4)));
      if (r6 != 0)
      {
        i = p->b;
        if (i < (*((u16 *) r6)))
        {
          r7 = (*((u8 **) (r6 + 4))) + (i * 8);
          r5 = *((u8 **) (r7 + 4));
          if (r5 != 0)
          {
            obj = *((u8 **) p);
            h = *((u16 *) (((u8 *) _call_via_r1(obj, *((i32 *) ((*((u8 **) obj)) + 0x144)))) + 0xA));
            new_var = (u16 *) (r5 + 4);
            v = ((i32) (((u32) (h << 27)) >> 27)) - 6;
            if (v < 0)
            {
              v += 0x18;
            }
            w = (v * 0x3C) + (((u32) (h << 21)) >> 26);
            if (((*((i32 *) r5)) != 0) && ((*new_var) != 0))
            {
              if (((u32) p->c) < ((u32) (*new_var)))
              {
                if (((i32) (r5[0xB] << 27)) >= 0)
                {
                  res = 0;
                  dv = p->d;
                  new_var2 = 0x2EE;
                  if (dv >= new_var2)
                  {
                    res = 1;
                  }
                  return res;
                }
                goto other;
              }
              return 0;
            }
            other:
            res = 0;

            if ((((i32) (p->b + 1)) < ((i32) (*((u16 *) r6)))) && (w >= (*((u16 *) (r7 + 8)))))
            {
              res = 1;
            }
            return res;
          }
        }
      }
    }
  }
  return 0;
}
