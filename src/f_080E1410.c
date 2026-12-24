/* HMcn semantic names: generated ABI aliases */
#define SceneContext_GetResourceQueue func_08008928
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  i32 unk0;
  u16 unk4;
  u16 unk6;
} Out;
u8 *SceneContext_GetResourceQueue(i32);
typedef struct{u32 w[2];} RetCC; RetCC func_0804E8BC(u32, i32, i32, i32, i32, i32, i32);
typedef struct{u32 a;u16 b;} OutCC;
inline static void appendCC(u8 *p, OutCC *v)
{
  u32 n;
  n = p[0];
  if (n < 128)
  {
    OutCC *q;
    q = (OutCC *) (p + ((n * 8) + 4));
    q->a = v->a;
    q->b = v->b;
    p[0] = n + 1;
  }
}
i32 func_08076AE0(void *);
inline static u32 count_entries(u8 *obj)
{
  return *((u32 *) (obj + 0x2164));
}

inline static i16 entry_x(u8 *obj, i32 i)
{
  return *((i16 *) (obj + ((i * 16) + 0x2168)));
}

i32 func_080E1410(u8 *obj)
{
  i32 i;
  u32 *countp;
  i16 *y;
  i16 *e;
  u8 *rec;
  u8 *q;
  i32 dx;
  u32 n;
  u32 off;
  Out out;
  func_08076AE0(obj);
  do
  {
    i = 0;
    {i32 t; do{ t = entry_x(obj, i) + 0x30; }while(0); if (t < (*((i16 *) (obj + 0x590)))) { do { i++; } while ((entry_x(obj, i) + 0x30) < (*((i16 *) (obj + 0x590)))); } }

    if (i < count_entries(obj))
    {
      countp = (u32 *) (obj + 0x2164);
      y = (i16 *) (obj + 0x590);
      do
      {
        off = (i * 16) + 0x2168;
        e = (i16 *) (off + (u32) obj);
        do
        {
          if ((*e) <= ((*y) + 0xA0))
          {
            rec = SceneContext_GetResourceQueue(*((i32 *) obj));
            dx = (*e) - (*y);
            appendCC(rec, (OutCC*)({ func_0804E8BC(*((i32 *) (e + 2)), dx, 5, 1, 1, 0, 0).w; }));
          }
          e += 8;
          i++;
        }
        while (i < (*countp));
      }
      while (0);
    }
    return 1;
  }
  while (0);
}
