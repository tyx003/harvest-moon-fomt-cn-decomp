#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u32 func_080D099C(void);
extern u8 *func_080D32E0(u8 *, u8 *);
extern u8 D_081073B8[];
void func_080B6FB0(u8 *arg0)
{
  i32 i;
  u32 v;
  u32 z;
  u32 n;
  u8 *b1;
  u8 *b2;
  u8 *p1;
  u8 *p2;
  v = 0;
  i = 0;
  b1 = arg0 + 0x9E;
  z = 0;
  b2 = arg0 + 0xDE;
  p1 = b1;
  p2 = b2;
  do
  {
    b1[i] = z;
    b2[i] = z;
    i++;
  }
  while (i <= 13);
  func_080D32E0(p1, arg0 + 0xB1C);
  switch (*((i32 *) (arg0 + 0xB18)))
  {
    case 0:
      n = 6;
      v = ((func_080D099C() & 0xFFFF) * n) >> 16;
      break;

    case 1:
      n = 7;
      v = ((func_080D099C() & 0xFFFF) * n) >> 16;
      v += 6;
      break;

    case 2:
      n = 7;
      v = ((func_080D099C() & 0xFFFF) * n) >> 16;
      v += 13;
      break;

  }

  {
    u32 off;
    i32 *state;
    u8 *dst;
    off = 0xB18;
    state = (i32 *) (arg0 - (-off));
    off += 0x25;
    dst = arg0 + off;
    dst[*state] = v;
  }
  func_080D32E0(p2, (D_081073B8 + 1) + (v * 13));
}
