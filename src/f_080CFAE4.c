#include "prelude.h"
#undef EC

typedef struct HeapBlock
{
  u32 size;
  u32 used;
  struct HeapBlock *prev;
  struct HeapBlock *next;
} HeapBlock;
void func_080CFAE4(void *ptr)
{
  struct HeapBlock *new_var2;
  HeapBlock *p;
  u32 new_var;
  HeapBlock *q;
  if (ptr)
  {
    p = (HeapBlock *) (((u8 *) ptr) - 16);
    q = p->prev;
    if (q && (q->used == 0))
    {
      {
        u32 n = q->size + 16;
        q->size = n + p->size;
      }
      q->next = p->next;
      if (p->next)
      {
        p->next->prev = q;
      }
      p = q;
    }
    ;
    new_var2 = p->next;
    if (new_var2 && (new_var2->used == 0))
    {
      {
        u32 n = p->size + 16;
        new_var = n;
        p->size = new_var + new_var2->size;
      }
      p->next = new_var2->next;
      if (new_var2->next)
      {
        new_var2->next->prev = p;
      }
    }
    p->used = 0;
  }
}
