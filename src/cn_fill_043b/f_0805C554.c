#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

extern u8 D_080FA1DE[]; /* groups of four 0..100 values (steps of 10), four per type */
extern u8 func_0809ADAC(i32); /* animal getter: byte at +0x1C (affection 0..255) */
extern i8 func_0809AC60(i32); /* animal getter: 10-bit field at +0x18 */
extern i32 func_080D099C(void);
/* Initialise the four 0x2C-byte entries at ui+0x110c (the table rendered by
 * func_0805A268): scale the byte inputs at entry+0x1D/+0x1E with the
 * 0xC49/60 fixed point into start (+0 and +16) and end (+4) values with
 * their span at +8, and clear/set the fixed fields (counter +12, tile style
 * 12 at +24, alpha 255 at +26 and +31, 0 at +28/+34/+42).  When the mode
 * flag ui[0x10ee] is 0, each entry also copies the four 0..100 values from
 * D_080FA1DE[4 * type] (type = entry+32) into +36..39 -- except entry #2,
 * which gets them zeroed.  When ui[0x10ee] is 1, first cache the animal's
 * two affection getters (*(ui+0x11bc)) into ui[0x1181]/ui[0x1182], set
 * ui+0x1184 = 0x80, and compute odds ui+0x118c = (250-affection)^2/1000 +
 * func_080D099C(1..4). */
void func_0805C554(u8 *ui)
{
  u8 *entry;
  i32 i;
  i32 randMask;
  i32 j;
  i32 start;
  i32 endVal;
  i32 temp;
  u8 *zeroPtr;
  randMask = 3;
  entry = ui + 0x110c;
  if (ui[0x10ee] == 1)
  {
    *(u16 *)(ui + 0x1184) = 0x80;
    ui[0x1181] = func_0809ADAC(*(i32 *)(ui + 0x11bc));
    ui[0x1182] = func_0809AC60(*(i32 *)(ui + 0x11bc));
    temp = 250 - ui[0x1181];
    start = temp * temp / 1000;
    temp = (func_080D099C() & randMask) + 1;
    start = start + temp;
    *(u16 *)(ui + 0x118c) = start;
  }
  i = 0;
  do
  {
    start = (0xC49 * entry[0x1D] + 0x580000) / 60;
    *(i32 *)entry = start;
    endVal = (0xC49 * entry[0x1E] + 0xC0000) / 60 + start;
    *(i32 *)(entry + 4) = endVal;
    *(i32 *)(entry + 8) = (endVal - start) / 60;
    *(i32 *)(entry + 12) = 0;
    *(u16 *)(entry + 24) = 12;
    *(u16 *)(entry + 26) = 255;
    entry[28] = 0;
    *(i32 *)(entry + 16) = start;
    *(i32 *)(entry + 20) = 0x6B80000;
    { u8 v = 255; entry[31] = v; }
    *(u16 *)(entry + 34) = 0;
    *(u16 *)(entry + 42) = 0;
    if (*(i16 *)(ui + 0x1104) == 0)
    {
      if (ui[0x10ee] == 1 && i == 2)
      {
        u8 *fillEnd = entry + 36;
        u8 zero = 0;
        zeroPtr = entry + 39;
        do { *zeroPtr = zero; zeroPtr--; } while ((i32)zeroPtr >= (i32)fillEnd);
      }
      else
      {
        for (j = 0; j <= 3; j++)
          { u8 *dst = entry + 36; dst[j] = D_080FA1DE[j + *(u16 *)(entry + 32) * 4]; }
      }
    }
    i++;
    entry += 44;
  } while (i <= 3);
}
