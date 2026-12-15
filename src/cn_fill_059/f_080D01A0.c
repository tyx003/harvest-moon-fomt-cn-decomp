#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  volatile u32 state;
  volatile u32 flag;
  volatile u32 index;
  u32 padC;
  u8 *array;
  u32 pad14;
  u32 count;
  u16 sum;
} LS080D0960;
extern LS080D0960 *D_0300041C;
extern u32 *D_03000420;
void func_080D02F8(void);
i32 func_080D01A0(void)
{
  LS080D0960 *f;
  LS080D0960 *f1;
  LS080D0960 *f3;
  u8 msg[4];
  u8 *m;
  u8 *m2;
  u32 idx;
  u32 idx2;
  u32 cmd;
  u32 q1;
  u32 q2;
  u32 fl;
  u16 sm;
  switch (D_0300041C->state)
  {
    case 0:
      break;

    case 1:
      f1 = D_0300041C;
      if (f1->flag == 1)
    {
      f1->flag = f1->flag + 1;
    }
      break;

    case 2:

    case 4:
      f = D_0300041C;
      if (f->flag == 1)
    {
      if (f->index < f->count)
      {
        idx = f->index;
        m = msg;
        cmd = 0x44;
        idx2 = f->index;
        q1 = (idx * 2) + ((u32) f->array);
        m[0] = cmd;
        m[1] = idx2;
        m[2] = *((u8 *) q1);
        m[3] = *((u8 *) (q1 + 1));
        q2 = (f->index * 2) + ((u32) f->array);
        f->sum = f->sum + ((*((u8 *) q2)) | ((*((u8 *) (q2 + 1))) << 8));
        *((volatile u32 *) 0x04000154) = *((u32 *) msg);
        f->index = f->index + 1;
        if (f->state != 4)
        {
          D_03000420[0x61] = D_03000420[0x61] + 1;
        }
      }
      else
      {
        sm = f->sum;
        m2 = msg;
        m2[0] = 0x45;
        m2[1] = 0;
        m2[2] = sm;
        sm >>= 8;
        m2[3] = sm;
        *((volatile u32 *) 0x04000154) = *((u32 *) msg);
        f->flag = f->flag + 1;
      }
    }
      break;

    case 3:
      f3 = D_0300041C;
      fl = f3->flag;
      if (fl > 1)
    {
      if (fl == 2)
      {
        func_080D02F8();
      }
    }
      break;

    default:
      return 9;
  }

  return 0;
}
