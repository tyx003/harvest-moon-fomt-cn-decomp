#define EntitySpriteController_Update func_080323A0
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 UpdateAnimationPlayback(void *);
typedef struct { u8 a : 2; u8 b : 6; } __attribute__((packed)) B8A;
void EntitySpriteController_Update(void *p)
{
  u8 *q;
  u8 *b;
  u8 *s;
  u8 *d;
  u8 v;
  B8A *f;
  u32 n;
  i32 flag;
  i32 val;
  i32 w;
  q = ((u8 *) p) + 0x47;
  if ((*q) == 0)
  {
    if ((UpdateAnimationPlayback(((u8 *) p) + 0x30) << 30) < 0)
    {
      q = ((u8 *) p) + 0x44;
      v = 1;
      goto st;
    }
  }
  else
  {
    v = 0;
    st:
    *q = v;
  }
  b = ((u8 *) p) + 0x8A;
  n = ((u32) ((*b) << 30)) >> 30;
  f = (B8A *) b;
  if (n != 0)
  {
    flag = 0;
    s = ((u8 *) p) + 0x87;
    if ((*s) == 0)
    {
      val = (int) UpdateAnimationPlayback(((u8 *) p) + 0x70);
      if ((val << 30) < 0)
      {
        d = ((u8 *) p) + 0x84;
        *d = 1;
      }
      w = val;
    }
    else
    {
      *s = n & 4;
      w = 2;
    }
    if (((w << 29) < 0) && (n != 2))
    {
      flag = 1;
    }
    if (flag != 0)
    {
      f->a = 0;
    }
  }
}
