/* HMcn semantic names: generated ABI aliases */
#define TilePaletteManager_TilePool_ResolveHandle func_08007D54
#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

i32 TilePaletteManager_TilePool_ResolveHandle(void *, i32);
typedef struct Node Node;
struct Node
{
  u32 color;
  Node *parent;
  Node *left;
  Node *right;
  u32 key;
  i32 value;
};
typedef struct 
{
  u32 field0;
  Node *field4;
  Node *end;
} Tree;
i32 func_08075670(Tree **arg0, u32 key)
{
  Tree *t = *arg0;
  u32 k = key;
  Node **hp = (Node **) (((u8 *) t) + 4);
  u32 *kp = &k;
  Node *y = hp[1];
  u32 x = (u32)y->parent;
  Node *hdr;
  i32 less;
  i32 found;
  while (x != 0)
  {
    less = ((Node *)x)->key < (*kp);
    if (less == 0)
    {
      y = (Node *)x;
      x = (u32)((Node *)x)->left;
    }
    else
    {
      x = (u32)((Node *)x)->right;
    }
  }

  hdr = hp[1];
  if ((y == hdr) || (x = (*kp) < y->key))
  {
    y = hdr;
  }
  found = y != t->end;
  if (!found)
  {
    return -1;
  }
  return TilePaletteManager_TilePool_ResolveHandle(t, y->value);
}
