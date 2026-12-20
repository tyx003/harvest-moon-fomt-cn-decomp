#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct 
{
  u32 a;
  u32 b;
  u32 c;
  u32 d;
  u8 *e;
} R;
extern R D_080FF084[];
extern u8 D_080FF218[];
void *func_080D314C(void *dst, const void *src, u32 n);
u32 func_080D3330(const char *s);
u32 func_0800DFB4(u8 *p);
void func_0800DF30(u8 *p, i32 v);
void func_080CA3FC(i32 a, i32 b);
void func_08083C6C(u8 *obj, u32 idx)
{
  R rec;
  u8 *new_var;
  u32 len;
  u32 off;
  u8 *new_var2;
  u8 *src;
  u8 *s;
  u8 a;
  u8 b;
  s = obj + 0x6170;
  src = D_080FF218;
  len = func_080D3330((const char *) src);
  if (len > 0x7F)
  {
    len = 0x7F;
  }
  func_080D314C(obj + 0x6170, src, len);
  s[len] = 0;
  off = idx * 20;
  rec = *((R *) (((u8 *) D_080FF084) + off));
  s = rec.e;
  switch (idx)
  {
    case 0:
      new_var = &a;
      func_0800DF30(new_var, 0x59);
      s = (u8 *) func_0800DFB4(&a);
      func_080CA3FC((i32)obj, (i32)s);
      break;

    new_var2 = rec.e;
    case 1:
      func_0800DF30(&b, 0x5A);
      s = (u8 *) func_0800DFB4(&b);
      func_080CA3FC((i32)obj, (i32)s);
      break;

    case 2:

    case 3:

    case 4:

    case 5:

    case 6:

    case 7:

    case 8:

    case 9:
    case 10:
      func_080CA3FC((i32)obj, (i32)s);
      break;

    case 11:

    case 12:

    case 13:

    case 14:

    case 15:

    case 16:

    case 17:

    case 18:

    case 19:
    {
      u8 *end;
      u32 room;
      u32 l;
      u8 *b = obj + 0x6170;
      u8 *nm = s;
      l = func_080D3330((const char *) b);
      end = b - (-l);
      room = 0x7F - l;
      if (room)
      {
        u32 n = func_080D3330((const char *) nm);
        if (n > room)
        {
          n = room;
        }
        func_080D314C(end, s, n);
        nm = end;
        nm[n] = 0;
      }
      func_080CA3FC((i32)obj, (i32)(obj + 0x6170));
    }
      break;

  }

  ;
}
