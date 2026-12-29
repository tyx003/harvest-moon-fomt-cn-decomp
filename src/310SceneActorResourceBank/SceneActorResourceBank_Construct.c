/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_PalettePool_Construct func_08007130
#define TilePaletteManager_PalettePool_AllocHandle func_08007374
#define TilePaletteManager_PalettePool_HandleToIndex func_080074C8
#include "prelude.h"
#undef EC

i32 TilePaletteManager_PalettePool_Construct(void *);
u32 TilePaletteManager_PalettePool_AllocHandle(void *);
u8 TilePaletteManager_PalettePool_HandleToIndex(void *, u32);
void *func_0805E410(void *, void *);
void func_080D30CC(void *, i32, void *);

/* One byte with an 8-bit bitfield: keeps agbcc from folding the |= 0xFF. */
typedef struct
{
  u8 flags:8;
} FlagByte;

/* 12-byte pooled-handle record (13 of them at bank+0xD10). The id word is
 * set elsewhere; here only the handle and its pool node index are filled. */
typedef struct
{
  u32 id;
  u32 handle;
  u8 index;
  u8 flag;
  u8 state;
} HandleEntry;

static inline void FillZero(u32 *cursor, u32 *end, u32 *value)
{
  u32 *cursorEnd = end; while (cursor != cursorEnd)
    *cursor++ = *value;
}

/* func_080AC0AC: initialises the actor/resource bank embedded at +4 of the
 * screen objects built by func_080AC424 and sub_080175C8 (destructor 0x080AC88C).
 * Takes ownership of the pointer handed over in *ownerSlot (auto_ptr move:
 * the slot is cleared, the taken pointer becomes the bank's root field and is
 * destroyed at the end if nobody has taken it back). Resets the 22 slot
 * groups at +0x238 (stride 0x84, flags |= 0xFF), allocates a pooled handle
 * for each of the 13 records at +0xD10, installs the 13 shared ROM graphics
 * archives into the index objects at +0xDB0 (stride 0x30), clears the owned
 * word fields at +0x1020/+0x1024/+0x1028, and zeroes the 100-entry
 * owned-pointer table at +4..+0x194. Returns the bank pointer.
 * Note: the do {} while (0) wrappers around some counter/pointer assignments
 * are load-bearing - agbcc allocates registers differently without them. */
u8 *func_080AC0AC(u8 *bank, void **ownerSlot)
{
  void *takenOwner;
  u8 *base;
  u8 *group;
  i32 groupsLeft;
  i32 entriesLeft;
  HandleEntry *entry;
  u8 *flag1;
  u8 *flag2;
  u32 *firstSlot;
  u16 *extraFields;
  u32 *slotsEnd;
  u8 *tail;
  u32 zero;

  takenOwner = *ownerSlot;
  *ownerSlot = 0;
  *(void **) bank = takenOwner;
  *(u32 *) (bank + 0x194) = 0;
  base = bank + 0x198;
  do { groupsLeft = 21; } while (0);
  {
    i32 offset = 0xA0;
    do
    {
      group = base + offset;
      ((FlagByte *) group)->flags |= 0xFF;
      group[1] = 0;
      group[2] = 0;
      group[3] = 1;
      offset += 0x84;
    }
    while (--groupsLeft != -1);
  }
  entry = (HandleEntry *) (base + 0xB78);
  do { entriesLeft = 12; } while (0);
  do { do { flag1 = base + 0xC14; } while (0); } while (0);
  do { flag2 = base + 0xC15; } while (0);
  extraFields = (u16 *) (bank + 0x102C);
  firstSlot = (u32 *) (bank + 4);
  slotsEnd = (u32 *) (bank + 0x194);
  do
  {
    TilePaletteManager_PalettePool_Construct(entry);
    entry->handle = TilePaletteManager_PalettePool_AllocHandle(entry);
    entry->index = TilePaletteManager_PalettePool_HandleToIndex(entry, entry->handle);
    entry->flag = 0xFF;
    entry->state = 0;
    entry++;
  }
  while (--entriesLeft != -1);
  zero = 0;
  *flag1 = zero;
  *flag2 = zero;
  func_0805E410(bank + 0xDB0, (void *) 0x08311B84);
  func_0805E410(bank + 0xDE0, (void *) 0x083ED9FC);
  func_0805E410(bank + 0xE10, (void *) 0x084A5068);
  func_0805E410(bank + 0xE40, (void *) 0x08480BDC);
  func_0805E410(bank + 0xE70, (void *) 0x084A3678);
  func_0805E410(bank + 0xEA0, (void *) 0x084A4F3C);
  func_0805E410(bank + 0xED0, (void *) 0x084A4E14);
  func_0805E410(bank + 0xF00, (void *) 0x083ED1BC);
  func_0805E410(bank + 0xF30, (void *) 0x084ADBDC);
  func_0805E410(bank + 0xF60, (void *) 0x084ACE34);
  func_0805E410(bank + 0xF90, (void *) 0x084AD4D0);
  func_0805E410(bank + 0xFC0, (void *) 0x084ABF08);
  func_0805E410(bank + 0xFF0, (void *) 0x08479108);
  *(u32 *) (bank + 0x1020) = zero;
  *(u32 *) (bank + 0x1024) = zero;
  tail = bank + 0x1028;
  *(u32 *) tail = zero;
  { u8 byteZero = 0; extraFields[0] = zero;
  extraFields[1] = zero;
  tail[9] = byteZero; }
  {
    u32 fillValue = zero;
    FillZero(firstSlot, slotsEnd, &fillValue);
  }
  { /* auto_ptr-style guard destructor: destroy the taken pointer if still held */
    void *remaining;
    remaining = *ownerSlot;
    if (remaining)
      func_080D30CC(remaining, 3, *(void **) (*(u8 **) ((u8 *) remaining + 0x90) + 8));
  }
  return bank;
}
