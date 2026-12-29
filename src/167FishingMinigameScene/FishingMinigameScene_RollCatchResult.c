#include "prelude.h"
#undef EC
i32 func_0800F614(u8 *object);
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

#define H(o,n) (*(i16*)((o)+(n)))
#define W(o,n) (*(i32*)((o)+(n)))
extern u8 D_080F9A7E[]; /* 6x6 bait x level bite-chance percentages */
extern u8 D_080F9A9C[]; /* 11x11 failure outcome table */
extern u8 D_080F9B20[]; /* 11x11 success outcome table */
i32 func_080D0680(i32, i32);
i32 func_080D0688(i32, i32);
i32 func_080D099C(void);
/* Roll a fishing bite and resolve it into a catch result (1/2 fish, 3/4/5
 * misses, 6 bait spent, 7 special bite, 8 rare item). */
i32 func_08054AC4(u8 *p)
{
  i32 catchResult;
  i32 probability;
  i32 biteTime;
  i32 biteLimit;
  i32 roll;
  u16 level;
  u16 index;
  u16 rank;
  u32 n;
  u8 baitValue;
  catchResult = 0;
  if (p[0x2324] == 0)
  {
    if (H(p, 0x2266))
    {
      level = func_080D0680(H(p, 0x2266) - 1, 50);
    }
    else
    {
      level = 0;
    }
    index = level;
    baitValue = p[0x2326];
    n = 5;
    if (baitValue <= 5)
    {
      n = baitValue;
    }
    probability = D_080F9A7E[n + (((i16) index) * 6)];
    if (((short) probability) > func_080D0688(func_080D099C(), 100))
    {
      p[0x2326] = 5;
      return 6;
    }
  }
  if (H(p, 0x22d8) == 143)
  {
    return 7;
  }
  biteTime = H(p, 0x22d8);
  do{biteLimit = p[0x22dc];}while(0);
  if (biteTime > biteLimit)
  {
    do{do{do{do{do{probability = 100;}while(0);}while(0);}while(0);}while(0);}while(0);
  }
  else
    if (biteTime > (biteLimit - 8))
  {
    do{do{do{do{do{probability = 70;}while(0);}while(0);}while(0);}while(0);}while(0);
  }
  else
  {
    roll = biteLimit - 16;
    do{do{do{do{do{probability = 0;}while(0);}while(0);}while(0);}while(0);}while(0);
    if (biteTime > roll)
    {
      do{do{do{do{do{probability = 30;}while(0);}while(0);}while(0);}while(0);}while(0);
    }
  }
  index = (H(p, 0x22d8) - 48) / 8;
  if (H(p, 0x2264))
  {
    rank = func_080D0680(H(p, 0x2264) - 1, 25) + 1;
  }
  else
  {
    rank = 0;
  }
  if (probability > func_080D0688(func_080D099C(), 100))
  {
    switch (D_080F9B20[((i16) rank) + (((i16) index) * 11)])
    {
      case 1:
        catchResult = 1;
        break;

      case 2:
        catchResult = 2;
        break;

      case 3:
        roll = func_080D0688(func_080D099C(), 100);
        catchResult = 2;
        if (roll <= 69)
          catchResult = 1;
        break;

    }

    if (((((!p[0x2324]) && (func_0800F614(((u8 *) W(p, 8)) + 0x1c38) != (-1))) && (W(p, 0x2270) > 299)) && (H(p, 0x2264) > 100)) && (func_080D0688(func_080D099C(), 100) <= 4))
    {
      catchResult = 8;
    }
  }
  else
  {
    switch (D_080F9A9C[((i16) rank) + (((i16) index) * 11)])
    {
      case 1:
        catchResult = 3;
        break;

      case 2:
        catchResult = 5;
        break;

      case 3:
        roll = func_080D0688(func_080D099C(), 100);
        catchResult = 4;
        if (roll <= 69)
          catchResult = 3;
        break;

    }

  }
  return catchResult;
}
