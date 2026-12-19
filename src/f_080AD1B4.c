#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct __attribute__((packed,aligned(2))) { u32 id:10; u16 x:16; u16 y:16; } AnimPos080D7FE8;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

void *func_080005D4(i32);
typedef struct { u8 x; } __attribute__((packed)) ByteArg;
typedef struct { u32 v[3]; } Box12;
typedef struct { u16 id : 10; u8 pad[4]; } RecAD;
typedef struct { void *obj; i32 pos; u8 flag; u8 b9; u8 b10; } Slot;
typedef Box12 (*GetBoxFn)(void *, u32);
typedef i32 (*GetIntFn)(void *);
typedef void (*DtorFn)(void *, i32);
void *func_080A4438(void *, i32, i32, void *, i32, i32, ByteArg);
i32 func_080AC008(Box12 *, i32, i32);
inline static void SetSlot(Slot *s, void *v)
{
  void *old = s->obj;
  if ((v != old) && old)
    (*((DtorFn *) ((*((u8 **) (((u8 *) old) + 0x24))) + 8)))(old, 3);
  s->obj = v;
}
i32 func_080AD1B4(void *arg0, void *arg1, u16 arg2)
{
  Box12 box;
  i16 sp18[2];
  int new_var3;
  u8 *p = (u8 *) arg1;
  Slot *q;
  i32 ret;
  Slot *new_var;
  i32 new_var2;
  i8 flag;
  ByteArg ba;
  box = (*((GetBoxFn *) ((*((u8 **) arg0)) + 0x34)))(arg0, ((RecAD *) arg1)->id);
  {
    AnimPos080D7FE8 *rec = (AnimPos080D7FE8 *) arg1;
    flag = (u8) (func_080AC008(&box, (i16) rec->x, (i16) rec->y) ^ 1);
    {
      i32 tx = rec->x;
      i32 ty = (i16) rec->y;
      sp18[0] = tx;
      sp18[1] = ty;
    }
  }
  { i32 value = (*((GetIntFn *) ((*((u8 **) arg0)) + 0x64)))(arg0);
  q = (Slot *) (((u8 *) arg0) + 0x102C);
  ret = value; new_var2 = *((i32 *) sp18); }
  q->pos = new_var2;
  SetSlot(q, 0);
  new_var = q;
  q->flag = flag;
  new_var3 = 0x1A9;
  if (new_var->flag)
  {
    ba.x = 0;
    SetSlot(q, func_080A4438(func_080005D4(0x40), ret, arg2, arg0, 2, 3, ba));
    q->b9 = 0x10;
    q->b10 = 0;
    return 0x10;
  }
  else
  {
    ba.x = 0;
    SetSlot(q, func_080A4438(func_080005D4(0x40), ret, new_var3, arg0, 2, 3, ba));
  }
  return 0;
}
