#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

u32 func_0809D2DC(void *);
u32 func_0809D2F0(void *);
typedef struct 
{
  u16 a : 4;
  u16 x : 6;
  u16 y : 6;
} Cell;
void func_0809DB50(u8 *p, u8 *counts)
{
  u32 y;
  u32 x;
  u32 t;
  Cell *c;
  for (y = 0; y < func_0809D2F0(p); y++)
  {
    for (x = 0; x < func_0809D2DC(p); x++)
    {
      c = (Cell *) ((p + ((2 * x) + (56 * y))) + 4);
      counts[(((u32) (*((u16 *) c))) << 22) >> 26]++;
      t = ((u8 *) c)[1];
      counts[t >> 2]++;
    }

  }

}
