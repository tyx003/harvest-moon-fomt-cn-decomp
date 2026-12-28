/* HMcn semantic names: generated ABI aliases */
#define FieldObjectAndCollision_TryMapPositionToFarmFieldCell func_0801BE8C
#include "prelude.h"

typedef struct 
{
  u32 kind : 10;
  i32 x : 16;
  i32 y : 16;
} __attribute__((packed, aligned(2))) PackedPos;
i32 FieldObjectAndCollision_TryMapPositionToFarmFieldCell(void *arg0, void *arg1, void *arg2)
{
  PackedPos *r = arg1;
  u32 base;
  i32 var_r7;
  u32 x;
  u32 y;
  int new_var;
  u32 cx;
  int new_var2;
  u32 cy;
  var_r7 = 0;
  if (r->kind == 2)
  {
    x = r->x / 8;
    y = r->y / 8;
    new_var = 0x16;
    new_var2 = 0x22;
    if ((((x >= new_var2) && (y >= new_var)) && (x <= 0x77)) && (y <= 0x47))
    {
      cx = (x - new_var2) >> 1;
      cy = (y - new_var) >> 1;
      base = *((u32 *) (((u8 *) arg0) + 0x1038));
      base += 0x9DC;
      *((u32 *) arg2) = (i32) (base + ((cx + (0x2B * cy)) * 4));
      *((u16 *) (((u8 *) arg2) + 4)) = (i16) ((cx * 2) + 0x22);
      *((u16 *) (((u8 *) arg2) + 6)) = (i16) ((cy * 2) + new_var);
      *((u16 *) (((u8 *) arg2) + 8)) = (i16) cx;
      *((u16 *) (((u8 *) arg2) + 0xA)) = (i16) cy;
      var_r7 = 1;
    }
  }
  return var_r7;
}
