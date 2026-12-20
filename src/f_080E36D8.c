#include "prelude.h"
void * func_080D32E0(void *, const void *);
u32 func_080D3330(const void *);
void * func_080D314C(void *, const void *, u32);
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_0810447C[]; /* "Spring" */
extern u8 D_08104480[]; /* "Summer" */
extern u8 D_08104484[]; /* "Fall" */
extern u8 D_08104488[]; /* "Winter" */
extern void func_0804E98C();
inline static void CopyStr(u8 *dst, const u8 *src) /* copy at most 31 chars + NUL */
{
  u32 n = func_080D3330(src);
  if (n > 0x1F)
    n = 0x1F;
  func_080D314C(dst, src, n);
  dst[n] = 0;
}

inline static void SetTextB(u8 *out, const u8 *src, u8 *buf) /* build text object: flag=1, string at +4 */
{
  CopyStr(buf, src);
  *out = 1;
  func_080D32E0(out + 4, buf);
}

inline static void SetArgB(u8 *out, u8 *in, u8 *buf) /* same, taking the string from args+8 */
{
  CopyStr(buf, *((u8 **) (in + 8)));
  *out = 1;
  func_080D32E0(out + 4, buf);
}
/* Dialogue format-argument expander: fills the text object at `out`
 * (flag byte +0, string at +4) for the message code `code` -- 0xF0 the
 * season name selected by args[5] (Spring/Summer/Fall/Winter), 0xF1 the
 * number args[4] as text (single digits get a full-width space 0x81 0x40
 * prefix so the width stays two chars), 0xF2 the string pointed to by
 * args+8.  Any other code produces an empty string. */
u8 *func_080E36D8(u8 *out, u8 *args, i32 code)
{
  u8 work[0x40];
  const u8 *seasonName;
  switch (code)
  {
    case 0xF0:
      switch ((i8) args[5]) /* season index */
    {
      case 0:
        SetTextB(out, D_0810447C, work);
        break;
      case 1:
        SetTextB(out, D_08104480, work);
        break;
      case 2:
        seasonName = D_08104484;
        goto season;
      case 3:
        seasonName = D_08104488;
        out++;
        out--;
        season:
      SetTextB(out, seasonName, work);
        break;
      default:
        goto def;
    }
      break;
    case 0xF1:
      if (((i8) args[4]) <= 9)
      {
        work[0] = 0x81; /* full-width space, keeps two-char width */
        work[1] = 0x40;
        func_0804E98C((i8) args[4], work + 2, 0);
      }
      else
      {
        func_0804E98C((i8) args[4], work, 0);
      }
      SetTextB(out, work, work + 32);
      break;
    case 0xF2:
      SetArgB(out, args, work + 8);
      break;
    default:
      def:
      work[0] = 0;
      *out = 0;
      func_080D32E0(out + 4, work);
      break;
  }
  return out;
}
