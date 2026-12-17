#include "prelude.h"
#undef EC
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct {
  u16 id;
  u16 vals[8];
  u16 a:12;
  u16 b:1;
  u16 c:3;
} Entry;
typedef struct {
  Entry e[128];
  u8 f[6];
  u8 count;
} Table;
extern Entry D_08100C48[];
Table *func_0809A2E4(Table *t)
{
  i32 i, j;
  u16 prev;
  u16 n;
  Entry *src;
  Entry *e = t->e;
  i = 127;
  do {
    e->id = 0;
    e->a = 0;
    e->b = 0;
    { Entry *nx = e + 1; do { i--; } while (0); for (j = 7; j >= 0; j--) e->vals[j] = 0; e = nx; }
  } while (i != -1);
  t->f[0] = 0;
  t->f[1] = 0;
  t->f[2] = 0;
  t->f[3] = 0;
  t->f[4] = 0;
  t->f[5] = 0;
  prev = 0;
  n = 0;
  for (src = D_08100C48; src->id != 0; src++) {
    if (src->id != prev) {
      t->e[n].id = src->id;
      n++;
      prev = src->id;
    }
  }
  t->count = n;
  return t;
}
