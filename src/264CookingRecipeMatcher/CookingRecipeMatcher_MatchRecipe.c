#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u16 id; i8 x; i8 y; } FoodBonus;
typedef struct { u16 id; u16 a; u16 b; u16 flags; u16 *required; FoodBonus *itemBonuses; FoodBonus *flagBonuses; } RecipeRule;
typedef struct { u16 id; u16 x; u16 y; u16 flags; u32 rest[3]; } FoodRecord;
typedef struct { u16 id; u16 items[8]; u16 flags : 12; u16 rest : 4; } RecipeInput;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern RecipeRule D_08101164[];

/* Recipe matcher: scans the rule table for the first rule satisfied by the
 * eight item ids and twelve flag bits of `input` and writes the resulting
 * FoodRecord to *out (id 0 when no rule passed). A rule passes only if every
 * entry of its required list is found among the items (u16 ids; bit 0x8000
 * marks an optional alternative whose group is skipped when found; codes
 * 0x200..0x203 match any one of six consecutive item ids), every flag bit of
 * rule->flags is present in input->flags (bit 0x1000 instead demands exactly
 * one of flag bits 1/6), and the leftover items and flags are exactly consumed
 * by the rule's two FoodBonus lists, whose signed x/y values accumulate into
 * the record; otherwise the rule fails and the scan continues with the next. */
inline static u16 CountLeftoverItems(u16 *items)
{
  u16 n;
  i32 i;
  u16 *p;
  n = 0;
  p = items;
  for (i = 7; i >= 0; i--)
  {
    if (*p)
      do{n = (u16) (((((u32) n) << 16) + 0x10000) >> 16);}while(0);
    p++;
  }

  return n;
}

FoodRecord *func_08099FC4(FoodRecord *out, RecipeInput *input)
{
  u16 items[8];
  FoodRecord food;
  RecipeRule *rule;
  u32 flags;
  u32 failed;
  u32 mask;
  FoodBonus *flagBonuses;
  u32 ruleFlags;
  i32 i;
  int maxIndex;
  i32 slot;
  i32 slot2;
  i32 k;
  u16 *src;
  u16 *dst;
  u16 *req;
  u16 *inputItems;
  FoodBonus *itemBonuses;
  i16 found;
  u32 key;
  u16 optional;
  rule = (void *)0x08100C48;
  food.id = 0;
  food.flags = input->flags;
  if (rule->id)
  {
    inputItems = input->items;
  }
  while (rule->id)
  {
    food.x = 0;
    food.y = 0;
    flags = input->flags;
    src = inputItems;
    dst = items;
    for (i = 7; i >= 0; i--)
    {
      *(dst++) = *(src++);
    }

    failed = 0;
    ruleFlags = rule->flags;
    if (ruleFlags & 0x1000)
    {
      mask = flags & 0x42;
      if (mask != 2)
      {
        failed = mask != 0x40;
      }
      flags &= 0xFFBD;
    }
    for (i = 0; i <= 11; i++)
    {
      mask = (1 << i) & rule->flags;
      if (mask)
      {
        if (flags & mask)
        {
          flags ^= mask;
        }
        else
        {
          failed = 1;
          break;
        }
      }
    }

    if (flags)
    {
      if (rule->flagBonuses)
      {
        {u32 bit; flagBonuses = rule->flagBonuses;
        bit = flagBonuses->id;
        while (bit)
        {
          if (flags & bit)
          {
            flags ^= bit;
            do{food.x += flagBonuses->x;
            food.y = flagBonuses->y + food.y;}while(0);
          }
          do{flagBonuses++;
          bit = flagBonuses->id;}while(0);
        }}
      }
      if (flags)
      {
        failed = 1;
      }
    }
    req = rule->required;
    while (*req)
    {
      found = -1;
      maxIndex = 7;
      switch (*req)
      {
        case 0x200:
          found = -1;
          for (k = 0; k < 8; k++)
          {
            if (((u16) (items[k] - 0x10)) <= 5)
            {
              found = k;
              break;
            }
          }

          break;

        case 0x201:
          found = -1;
          for (k = 0; k < 8; k++)
          {
            if (((u16) (items[k] - 0x1D)) <= 5)
            {
              found = k;
              break;
            }
          }

          break;

        case 0x202:
          found = -1;
          for (k = 0; k < 8; k++)
          {
            if (((u16) (items[k] - 0x23)) <= 5)
            {
              found = k;
              break;
            }
          }

          break;

        case 0x203:
          found = -1;
          for (k = 0; k < 8; k++)
          {
            if (((u16) (items[k] - 0x17)) <= 5)
            {
              found = k;
              break;
            }
          }

          break;

        default:
          slot = 0;
          key = (*req) & 0xFFF;
          optional = (*req) & 0x8000;
          dst = items;
          do
          {
            if ((*dst) == key)
            {
              found = slot;
              if (optional)
              {
                do
                {
                  req++;
                }
                while ((*req) & 0x8000);
              }
              break;
            }
            dst++;
            slot++;
          }
          while (slot <= maxIndex);
          break;

      }

      if (found == (-1))
      {
        if (!((*req) & 0x8000))
        {
          failed = 1;
          break;
        }
      }
      else
      {
        items[found] = 0;
      }
      do{do{req++;}while(0);}while(0);
    }

    if (CountLeftoverItems(items))
    {
      if (rule->itemBonuses)
      {
        itemBonuses = rule->itemBonuses;
        while (itemBonuses->id)
        {
          for (slot2 = 0; slot2 < 8; slot2++)
          {
            dst = &items[slot2];
            if ((*dst) == itemBonuses->id)
            {
              *dst = 0;
              food.x += itemBonuses->x;
              food.y = itemBonuses->y + food.y;
              break;
            }
          }

          itemBonuses++;
        }

      }
    }
    if (CountLeftoverItems(items) != 0U)
    {
      failed = 1;
    }
    if (!failed)
    {
      food.id = rule->id;
      break;
    }
    rule++;
  }

  *out = food;
  return out;
}
