#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080E6EB8[];
void func_08075AD8(void *, u8);
i32 func_0800C610(void *);
i32 func_0800CFA4(void *);
i32 func_0800CFD4(void *);
void func_08069AC8(void *, i32);
/* One selectable page of the menu. */
typedef struct 
{
  i32 kind;
  u16 value;
} MenuEntry;
/* The menu's page list, capacity 7 entries after the count. */
typedef struct 
{
  u32 count;
  MenuEntry entries[7];
} MenuList;
inline static void ClearEntry(MenuEntry *e)
{
  e->kind = 0;
  e->value = 0;
}

inline static void CopyEntry(MenuEntry *d, MenuEntry *s)
{
  if (d)
    *d = *s;
}

inline static void AddEntry(MenuList *l, MenuEntry *s)
{
  u32 n;
  u32 off;
  n = l->count;
  if (n <= 6)
  {
    off = (n * 8) + 4;
    CopyEntry((MenuEntry *) (((u8 *) l) + off), s);
    l->count++;
  }
}

inline static i32 AnyEntries(i32 n)
{
  return ((i32) ((0 - n) | n)) < 0;
}

/* Builds the start/pause menu. Initializes the shared menu object
 * (func_08075AD8, vtable D_080E6EB8, game state at +0x120) and fills the
 * page list at +0x124: page 0 always; the chicken page (kind 1) only when
 * the coop (state+0x410) has chickens; the two barn pages (kinds 2/3) only
 * when state+0x5F0 reports animals (func_0800CFA4/func_0800CFD4); pages
 * 4, 5, 6 always. The selection word (+0x160) starts at 0 and func_08069AC8
 * opens the page matching the first entry. The volatile store, the nested
 * do/while(0) chain and the hand-inlined first AddEntry are register-
 * allocation shape. */
void *func_0805FABC(u8 *p, u8 *base, u8 flag)
{
  MenuEntry e;
  MenuList *l;
  u8 **owner;
  func_08075AD8(p, flag);
  *((void **) (p + 4)) = D_080E6EB8;
  *((u8 **) (p + 0x120)) = base;
  l = (MenuList *) (p + 0x124);
  l->count = 0;
  {
    MenuEntry *v;
    u16 *h;
    v = &e;
    *((volatile i32 *) (&v->kind)) = 0;
    h = &v->value;
    *h = 0;
  }
  e.kind = 0;
  CopyEntry((MenuEntry *) (p + 0x128), &e);
  l->count++;
  do{do{do{do{do{do{do{do{do{do{owner = (u8 **) (((u8 *) l) - 4);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
  if (AnyEntries(func_0800C610((*owner) + 0x410)))
  {
    e.kind = 1;
    {
      MenuList *q = l;
      u32 n;
      u32 off;
            n = q->count;
      if (n <= 6)
      {
        off = (n * 8) + 4;
        CopyEntry((MenuEntry *) (((u8 *) q) + off), &e);
 l->count++; q = 0;
      }
    }
  }
  if (AnyEntries(func_0800CFA4((*owner) + 0x5f0)))
  {
    e.kind = 2;
    AddEntry((MenuList *) (p + 0x124), &e);
  }
  if (AnyEntries(func_0800CFD4((*owner) + 0x5f0)))
  {
    e.kind = 3;
    AddEntry((MenuList *) (p + 0x124), &e);
  }
  e.kind = 4;
  AddEntry((MenuList *) (p + 0x124), &e);
  e.kind = 5;
  AddEntry((MenuList *) (p + 0x124), &e);
  e.kind = 6;
  AddEntry((MenuList *) (p + 0x124), &e);
  *((i32 *) (p + 0x160)) = 0;
  func_08069AC8(p, *((i32 *) (p + 0x128)));
  return p;
}
