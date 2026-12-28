/* HMcn semantic names: generated ABI aliases */
#define WorldMapHelpers_TryPickForageItem func_0801725C
#include "prelude.h"

typedef struct {u8 valid,pad[3];i32 kind,x,y;u8 pending,pad17[3];} PickOut;
i32 D_08009B70(i32, i32);
i32 D_080A16CC(i32, i32, i32);
i32 GetForageItem(void *, i32, i32);
i32 D_080A192C(i32, i32);
i32 D_080A19FC(i32, i32, i32);
typedef struct 
{
  u8 v;
} __attribute__((packed)) Flag174;
typedef struct 
{
  i32 kind;
  i32 unk;
  i16 x;
  i16 y;
  i32 z;
} Local174;
i32 WorldMapHelpers_TryPickForageItem(i32 a, i32 b, i32 c, i32 d, i32 count, Flag174 flag, PickOut *out)
{
  Local174 local;
  Local174 *p;
  u8 f;
  i32 n;
  i32 k;
  f = flag.v;
  GetForageItem(&local, b, c);
  p = &local;
  n = 0;
  if (f)
  {
    switch (p->kind)
    {
      case 19: n = 2; break;
      case 20: n = 7; break;
      default: goto fail;
    }
  }
  else if (p->kind != 18)
  {
    if (p->kind != 21) goto fail;
    n = 1;
  }
  out->pending = 0;
  n = count - n;
  if (n <= 0) goto fail;
  if (p->kind != 18)
  {
    D_080A19FC(b, c, n);
    if (p->kind != 18 && D_080A192C(b, c) != 0) goto fail;
  }
  D_080A16CC(b, c, d);
  out->valid = 1;
  out->x = p->x;
  out->y = p->y;
  switch (p->kind)
  {
    case 21: D_08009B70(a, 6); k = 7; break;
    case 18: D_08009B70(a, 1); k = 4; break;
    case 19: k = 6; break;
    case 20: k = 9; break;
    default: goto ok;
  }
  out->kind = k;
ok:
  return 1;
fail:
  return 0;
}
