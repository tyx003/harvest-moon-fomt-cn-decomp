#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct
{
  u8 b[3];
} __attribute__((packed)) Item3;
i32 func_0800B7EC(i32, i32);
i32 func_0800C028(i32);
i32 func_0800DC88(i32 *, i32);
i32 func_0800DDEC(i32 *, i8, i8);
i32 func_0800DF14(i32, i32);
i32 func_0800DF30(u8 *, i32);
i32 func_0800EFCC(i32 *);
i32 func_0800F04C(void *);
i32 func_0800F390(i32, i32);
i32 func_0800F3C8(i32, u8);
i32 *func_0800FCBC(i32, i32);
i16 func_08096A70(void *, void *);
u16 func_0809725C(void *, i32, i32 *);
u16 func_080972BC(void *, i32 *);
i32 func_080D314C(u8 *, i32 *, i32);
static inline u16 *inline_fn(void *arg0)
{
  return (u16 *) (((u8 *) arg0) + 0x348);
}

/* func_080970B0: finishes the kitchen's cooking flow. Resolves the selected
 * recipe record (func_0809725C) and caches its dish id in the u16 at
 * screen+0x348, then consumes the eight ingredient records at screen+0x2BB0:
 * each valid one is looked up with func_08096A70 and removed either
 * from the rucksack (found index <= 7: slot reset via a default
 * RucksackItem) or from the shelf list at scene+0x1F4 (index - 8, one
 * removed via func_0800DF14). The dish itself is built into the held-item
 * slot at scene+0x1C2C: ids 1..0xAB become a Food (bonuses taken from the
 * record's bytes 2 and 4), anything else an Article (id - 0xAC).
 * func_080972BC plays the result; its taste value 0..3 maps to screen state
 * 3..6 at +0x33D4, the dish id is mirrored to +0x33DC when nonzero, the
 * byte at +0x33D2 is cleared, and the taste value is returned. */
i16 func_080970B0(void *screen)
{
  struct
  {
    i32 data[5];
    i32 item;
  } dish;
  Item3 copy;
  u8 article[4];
  i16 *statePtr;
  u8 *sceneBase;
  i32 notFound;
  u16 dishIdCopy;
  i16 found;
  struct
  {
    i32 data[5];
    i32 item;
  } *unused;
  i16 taste;
  i16 nextState;
  i32 *rucksackSlot;
  i32 heldSlot;
  i32 shelfList;
  i32 ingredientsLeft;
  u16 tasteRaw;
  u16 dishId;
  void *ingredient;
  {
    u16 *field = inline_fn(screen);
    u16 value = func_0809725C(screen, (i32) field, dish.data);
    *field = value;
  }
  shelfList = func_0800C028((*((i32 *) (((u8 *) screen) + 0x8C))) + 0x1F4);
  notFound = -1;
  ingredient = ((u8 *) screen) + 0x2BB0;
  ingredientsLeft = 7;
  do
  {
    if ((func_0800F04C(ingredient) << 24) == 0)
    {
      found = func_08096A70(screen, ingredient);
      if (found != notFound)
      {
        if (found <= 7)
        {
          rucksackSlot = func_0800FCBC((*((i32 *) (((u8 *) screen) + 0x8C))) + 0x1C38, found);
          func_0800EFCC(&dish.item);
          *rucksackSlot = dish.item;
        }
        else
        {
          func_0800DF14(func_0800B7EC(shelfList, found - 8), 1);
        }
      }
    }
    ingredient = ((u8 *) ingredient) + 4;
    ingredientsLeft--;
  }
  while (ingredientsLeft >= 0);
  statePtr = (i16 *) (((u8 *) screen) + 0x348);
  unused = (void *)&dish;
  if (*(u16 *) statePtr <= 0xABU)
  {
    func_0800DC88(&dish.item, *(u16 *) statePtr - 1);
    func_0800DDEC(&(&dish)->item, (i8) (*((u16 *) (((u8 *) (&dish.data)) + 2))), *((i8 *) (((u8 *) (&dish.data)) + 4)));
    sceneBase = (u8 *) screen;
    heldSlot = (*((i32 *) (sceneBase + 0x8C))) + 0x1C2C;
    func_080D314C((u8 *) (&copy), &dish.item, 3);
    {u32 lo = copy.b[0]; u32 mid = ((*((volatile u8 *) (&copy.b[1]))) << 8) | lo; func_0800F390(heldSlot, ((*((volatile u8 *) (&copy.b[2]))) << 16) | mid);}
  }
  else
  {
    func_0800DF30(article, (*((volatile u16 *) statePtr)) - 0xAC);
    func_0800F3C8((*((i32 *) (((u8 *) screen) + 0x8C))) + 0x1C2C, article[0]);
  }
  tasteRaw = func_080972BC(screen, dish.data);
  taste = (i16) tasteRaw;
  if (taste != 0)
  {
    dishIdCopy = *inline_fn(screen);
    *((u16 *) (((u8 *) screen) + 0x33DC)) = dishIdCopy;
  }
  switch (taste)
  {
    case 0:
      statePtr = (i16 *) (((u8 *) screen) + 0x33D4);
      nextState = 3;
      goto done;

    case 1:
      statePtr = (i16 *) (((u8 *) screen) + 0x33D4);
      nextState = 4;
      goto done;

    case 2:
      statePtr = (i16 *) (((u8 *) screen) + 0x33D4);
      nextState = 5;
      goto done;

    case 3:
      statePtr = (i16 *) (((u8 *) screen) + 0x33D4);
      nextState = 6;
      goto done;

  }

  goto end976;
  done:
  *statePtr = nextState;

  end976:
  *((i8 *) (((u8 *) screen) + 0x33D2)) = 0;

  return (i16) tasteRaw;
}
