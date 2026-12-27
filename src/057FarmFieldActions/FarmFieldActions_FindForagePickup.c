#include "prelude.h"

typedef struct 
{
  u8 x;
} __attribute__((packed)) ByteArg;
typedef struct 
{
  u32 id : 10;
  i32 x : 16;
  i32 y : 16;
} __attribute__((packed, aligned(2))) PackedPos;
typedef struct 
{
  u8 flag;
  u8 pad[3];
  i32 kind;
  i32 x;
  i32 y;
  u8 ok;
  u8 pad2[3];
} PickOut;
i32 GetSeason(void *);
i32 D_080A1758(i32, u32, i16 *, i32);
void GetForageItem(i16 *, i32, i32);
void func_0801725C(u8 *a, u8 *b, i32 c, i32 d, i32 e, ByteArg f, PickOut *out);
void D_080A59B0(void *, i32, i16 *, i32, i32);

/* Player forages at the tile box `pos` (a PackedPos spot id + box origin):
 * finds a wild forage spot there for this season, picks it, and if the picked
 * item is a tree or rock spot (kinds 4, 6, 7, 9) blanks its tiles on layer 1.
 * Returns 1 if a spot was picked, 0 otherwise. */
#define FarmFieldActions_FindForagePickup func_0801CE98
i32 FarmFieldActions_FindForagePickup(void *state, u8 *pos, i32 count, u8 pickup, PickOut *out)
{
  i32 new_var3;
  i32 new_var4;
  ByteArg flag_arg;
  i16 info[8];
  i16 box[4];
  i16 tile[2];
  i16 *item_ptr;
  u8 *save;
  u8 *forage;
  i32 season;
  i32 spot;
  i32 size;
  void *new_var2;
  i32 tile_x;
  i32 tile_y;
  u8 *new_var;
  forage = (*((u8 **) (((u8 *) state) + 0x1038))) + 0x34C8;
  season = GetSeason(forage - 0x34B8);
  {
    i32 rx;
    i32 ry;
    rx = ((PackedPos *) pos)->x;
    new_var3 = (spot = 4);
    ry = ((PackedPos *) pos)->y;
    box[0] = rx;
    box[1] = ry;
    box[2] = ++rx;
    box[3] = (++ry) ^ 0;
  }
  spot = D_080A1758((i32) forage, (((u32) (*((u16 *) pos))) << 22) >> 22, box, season);
  if (spot != (-1))
  {
    GetForageItem(info, (i32) forage, spot);
    new_var = pos;
    item_ptr = info;
    save = *((u8 **) (((u8 *) state) + 0x1038));
    flag_arg.x = pickup;
    func_0801725C(save + 0x14, save + 0x34C8, spot, season, count, flag_arg, out);
    new_var2 = state;
    if (out->flag != 0)
    {
      if (((((u32) (*((u16 *) new_var))) << 22) >> 22) == (*(*((u32 **) (((u8 *) new_var2) + 4)))))
      {
        switch (out->kind){case 4: size=2; spot=2; break; case 7: size=4; L7: spot=4; break; case 6: size=4; goto L7; case 9: size=6; spot=4; break; default: return 0;}
        tile_x = item_ptr[4] / 8;
        tile_y = item_ptr[5] / 8;
        new_var4 = size;
        tile[0] = tile_x;
        tile[1] = tile_y;
        D_080A59B0(*((u8 **) (((u8 *) state) + 4)), 1, tile, new_var4, spot);
      }
    }
    return 1;
  }
  return 0;
}
