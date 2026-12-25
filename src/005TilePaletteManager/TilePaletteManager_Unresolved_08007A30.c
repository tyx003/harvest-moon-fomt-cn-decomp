/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_Unresolved_08007A30 func_08007A30
#define TilePaletteManager_Unresolved_08007EF0 func_08007EF0
#define TilePaletteManager_Unresolved_08007F8C func_08007F8C
#define TilePaletteManager_Unresolved_080080A8 func_080080A8
#include "prelude.h"
#include "gbaio.h"
void TilePaletteManager_Unresolved_08007EF0(void *, u32, u32);
void TilePaletteManager_Unresolved_08007F8C(void *, u32, u32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void TilePaletteManager_Unresolved_080080A8(u8 *p, u32 a, u32 b);
typedef struct 
{
  u16 start : 10;
  u16 mode : 4;
  u16 x : 2;
  u16 active;
  u16 serial;
  u16 pad;
} Node;
/* Release every pool node overlapping [start, start+size); the caller's range becomes the func_080CFAE4 list. */
void TilePaletteManager_Unresolved_08007A30(i32 unused, u32 start, u32 size)
{
  u8 *new_var4;
  union _PermuterAnon1
  {
    u32 word;
    u16 half[2];
  } startWord;
  union _PermuterAnon1 sizeWord;
  u32 end;
  u8 *buffer;
  u8 *lengthPtr;
  int new_var;
  u16 *active2;
  u16 *new_var3;
  u32 *base;
  u16 *active1;
  u16 *count1;
  u16 *count2;
  u32 i;
  int new_var2;
  u16 n;
  u8 *slot;
  u8 *ent;
  u32 bit;
  u32 found;
  u32 mask;
  u32 *wordp;
  u32 st;
  Node *nd;
  startWord.word = start;
  sizeWord.word = size;
  base = *((u32 **) (MEM_IWRAM + 0x408));
  active1 = (u16 *) (((u8 *) base) + 0x92A);
  if ((*active1) != 0)
  {
    TilePaletteManager_Unresolved_08007F8C(((u8 *) base) + 0x824, *((u16 *) (((u8 *) base) + 0x928)), *active1);
    *active1 = 0;
  }
  if (sizeWord.word != 0)
  {
    end = startWord.word;
    end = sizeWord.word + end;
    i = 0;
    count1 = (u16 *) (((u8 *) base) + 0x920);
    n = *count1;
    active2 = active1;
    buffer = ((u8 *) count1) - 0xFC;
    lengthPtr = ((u8 *) base) + 0x928;
    count2 = count1;
    if (n)
    {
      new_var2 = 0xFF;
      slot = (ent = ((u8 *) base) + 0x24);
      while (1)
      {
        found = 0;
        new_var = new_var2;
        if (i <= new_var)
        {
          bit = (*((u32 *) (((u8 *) base) + (((i >> 3) >> 2) << 2)))) & (1 << (i & 0x1F));
          found = ((u32) ((0 - bit) | bit)) >> 0x1F;
        }
        if (found != 0)
        {
          new_var4 = ((u8 *) base) + 0x20;
          nd = (Node *) ent;
          if ((startWord.word < ((st = nd->start) + (1 << nd->mode))) && (st < end))
          {
            TilePaletteManager_Unresolved_080080A8(buffer, nd->start, nd->mode);
            *((u16 *) (ent + 4)) = 0;
            *((u32 *) ent) = *((u32 *) new_var4);
            *((u32 *) new_var4) = (u32) slot;
            if (i <= new_var)
            {
              wordp = (u32 *) (((u8 *) base) + ((i >> 5) << 2));
              mask = 1 << (i & 0x1F);
              *wordp &= ~mask;
            }
            *count2 = (*count2) - 1;
          }
        }
        new_var3 = count2;
        ent += 8;
        slot += 8;
        i++;
        if (((*new_var3) == 0) || (i > new_var))
        {
          break;
        }
      }

    }
    TilePaletteManager_Unresolved_08007EF0(buffer, startWord.word, sizeWord.word);
    *((u16 *) lengthPtr) = startWord.half[0];
    *active2 = sizeWord.half[0];
  }
}
