#include "prelude.h"
#undef EC

typedef struct 
{
  u16 w0;
  u8 b2;
} Result16;
typedef struct 
{
  u16 w0;
  u8 b2;
} PairRec;
typedef struct RBNode
{
  u32 color;
  struct RBNode *f4;
  struct RBNode *left;
  struct RBNode *right;
  i32 key;
  u32 value;
} RBNode;
typedef struct 
{
  u32 f0;
  RBNode *head;
  u32 count;
} Tree;
typedef struct 
{
  u32 next;
  u32 count;
  Tree tree;
} Pool;
typedef struct 
{
  i32 key;
  u32 pair;
} InsRec;
typedef struct 
{
  RBNode *result;
  RBNode *head;
  RBNode *insOut;
  u32 gap;
  InsRec rec;
  InsRec recOut;
  i32 key;
  PairRec pair;
} Frame;
void func_080E3A9C(void **out, Tree *tree, InsRec *rec);
Result16 *func_080AA87C(Result16 *out, Pool *pool, i32 keyArg)
{
  i32 arg2;
  Frame f;
  RBNode *found;
  RBNode *n;
  RBNode *head;
  i32 flag;
  i32 flag2,flag3;
  i32 searchKey;
  i32 *pkey;
  Tree *tp;
  unsigned long long new_var;
  RBNode **rp;
  Tree *saved;
  f.key = keyArg;
  arg2 = keyArg;
  if (arg2 == 13)
  {
    u32 a = 0x3E6;
    u32 b = 11;
    out->w0 = a;
    out->b2 = b;
    return out;
  }
  do{rp = &f.result;}while(0);
  do{do{do{do{do{do{do{do{tp = &pool->tree;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
  do{pkey = &f.key;}while(0);
  do{do{do{do{do{found = tp->head;}while(0);}while(0);}while(0);}while(0);}while(0);
  n = found->f4;
  saved = tp;
  if (n)
  {
    searchKey = arg2;
    do
    {
      do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{do{flag = 0;}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);}while(0);
      if (n->key < searchKey)
      {
        flag = 1;
      }
      if (flag == 0)
      {
        found = n;
        n = n->left;
      }
      else
      {
        n = n->right;
      }
    }
    while (n);
  }
  head = tp->head;
  if (found == head) goto absent;
  {
    do{do{do{do{do{flag2 = 0;}while(0);}while(0);}while(0);}while(0);}while(0);
    if ((*pkey) < found->key)
    {
      flag2 = 1;
    }
    if (flag2)
    {
      absent:
      found = head;
    }
    searchKey = arg2;
  }
  *rp = found;
  f.head = saved->head;
  flag3 = 0;
  if (f.result == f.head)
  {
    flag3 = 1;
  }
  if (flag3)
  {
    void **ins = (void **) (&f.insOut);
    {
      PairRec *p = &f.pair;
      u32 a = pool->next;
      u32 b = pool->count;
      p->w0 = a;
      p->b2 = b;
    }
    f.recOut.key = f.key;
    f.recOut.pair = *((u32 *) (&f.pair));
    f.rec.key = f.recOut.key;
    f.rec.pair = f.recOut.pair;
    {Tree *t2 = saved; saved = 0; func_080E3A9C(ins, t2, &f.rec);}
    f.result = f.insOut;
    pool->next += 4;
    pool->count++;
  }
  *((u32 *) out) = f.result->value;
  return out;
}
