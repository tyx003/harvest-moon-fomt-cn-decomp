#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define LOW16_HI(x) (((u32)(u16)(u32)(x))>>16)
#define MENU_HALF(o) (*(u16*)(menu+(o)))
#define SUB_STATE_BASE (*(u8**)(menu+0x8C))
typedef struct RecM
{
  u16 id;
  i16 x;
  i16 y;
  u16 flags;
  u32 rest[3];
} RecM;
typedef struct RecIds
{
  u16 id;
  u16 ids[8];
  u16 flags;
} RecIds;
typedef struct FlagM
{
  u8 a : 3;
  u8 count : 4;
  u8 b : 1;
} __attribute__((packed)) FlagM;
void func_0809725C(void *, void *, void *);
void func_0809A3A8(void *, void *, i32);
void func_0809A3F8(void *, void *);
i32 func_0809A490(void *, u16);
inline static void BumpMenuCounter(u8 *menu)
{
  u8 *state;
  state = *((u8 **) (menu + 0x8C));
  ((FlagM *) (state + 0x21C3))->count++;
}

/* Handles one record update for the menu at menu. Ids 155..160 only set a flag
 * slot. Otherwise a slot whose id matches is overwritten and returns 1. If the
 * record's ids and flags are unchanged it returns 2. If they changed, the cursor
 * movement from the saved record is encoded into two direction bytes at
 * 0x33DE/0x33DF and it returns 3. */
i32 func_080972BC(u8 *menu, RecM *rec)
{
  RecM state;
  RecIds saved;
  RecIds *live;
  int b_far;
  i32 i;
  i32 j;
  i32 changed;
  i32 dx;
  i32 dy;
  u32 flag_bytes;
  u16 *unused_pa;
  u16 *unused_pb;
  i32 k;
  i32 j3;
  u8 hcode;
  u32 vcode;
  if (((u16) (rec->id - 155)) <= 5)
  {
    if ((u8) func_0809A490(SUB_STATE_BASE + 0x2214, rec->id))
    {
      BumpMenuCounter(menu);
    }
    return 0;
  }
  for (i = 0; i < menu[0x368]; i++)
  {
    func_0809A3A8(SUB_STATE_BASE + 0x2214, menu + 0x334, i);
    if (MENU_HALF(0x348) == MENU_HALF(0x334))
    {
      if (!(menu[0x347] & 16))
      {
        func_0809A3F8(SUB_STATE_BASE + 0x2214, menu + 0x348);
        switch (rec->id)
        {
          case 25:

          case 80:

          case 126:

          case 141:
            BumpMenuCounter(menu);
            break;

        }

        return 1;
      }
      break;
    }
  }

  changed = 0;
  saved = *((RecIds *) (menu + 0x334));
  live = (RecIds *) (menu + 0x348);
  flag_bytes = (u32)(menu+0x34A);
  for (k = 0; k <= 7; k++)
  {
    {u32 flag; do{flag=((u16*)flag_bytes)[k];}while(0); if(!flag) continue;}
    {
      for (j = 0; j <= 7; j++)
      {
        if (live->ids[k] == saved.ids[j])
        {
          saved.ids[j] = 0;
          break;
        }
      }

      if (j == 8)
      {
        changed = 1;
        break;
      }
    }
  }

  b_far = 17;
  for (j3 = 0; j3 <= 7; j3++)
  {
    if (saved.ids[j3])
    {
      changed = 1;
      break;
    }
  }

  if (((u32) (MENU_HALF(0x35A) << 20)) != ((u32) (MENU_HALF(0x346) << 20)))
  {
    changed = 1;
  }
  if (!changed)
  {
    return 2;
  }
  func_0809725C(menu, menu + 0x334, &state);
  do{do
  {
    dx = rec->x - state.x;
  }
  while (0);}while(0);
  dy = rec->y - state.y;
  vcode = LOW16_HI(dy);
  {u32 wrap = LOW16_HI(dx); if (wrap) { dy += dx; dy += dx; dy += dx; dy += dx; dy += dx; goto lz; } }
  if (dx <= (-11))
  {
    lz: hcode = vcode;
  }
  else
    if (dx <= (-6))
  {
    hcode = 1;
  }
  else
    if (dx <= (-2))
  {
    hcode = 2;
  }
  else
    if (dx == (-1))
  {
    hcode = 3;
  }
  else
    if (dx == 0)
  {
    hcode = 4;
  }
  else
    if (dx == 1)
  {
    hcode = 5;
  }
  else
    if (dx <= 5)
  {
    hcode = 6;
  }
  else
    if (dx <= 10)
  {
    hcode = 7;
  }
  else
  {
    hcode = 8;
  }
  if (dy <= (-11))
  {
    vcode = b_far;
    if (hcode == 8)
    {
      vcode = 16;
    }
  }
  else
    if (dy <= (-6))
  {
    vcode = 15;
    if (hcode == 7)
    {
      vcode = 14;
    }
  }
  else
    if (dy <= (-2))
  {
    vcode = 13;
    if (hcode == 6)
    {
      vcode = 12;
    }
  }
  else
    if (dy == (-1))
  {
    vcode = 11;
    if (hcode == 5)
    {
      vcode = 10;
    }
  }
  else
    if (dy == 0)
  {
    vcode = 9;
    if (hcode == 4)
    {
      vcode = 8;
    }
  }
  else
    if (dy == 1)
  {
    vcode = 7;
    if (hcode == 3)
    {
      vcode = 6;
    }
  }
  else
    if (dy <= 5)
  {
    vcode = 5;
    if (hcode == 2)
    {
      vcode = 4;
    }
  }
  else
    if (dy <= 10)
  {
    vcode = 3;
    if (hcode == 1)
    {
      vcode = 2;
    }
  }
  else
  {
    vcode = hcode != 0;
  }
  menu[0x33DE] = hcode;
  menu[0x33DF] = vcode;
  return 3;
}
