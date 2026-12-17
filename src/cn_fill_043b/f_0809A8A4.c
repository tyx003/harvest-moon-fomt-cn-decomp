#include "prelude.h"
#undef EC
typedef void (*MPlayFunc)();
typedef union { u8 b[6]; struct { u16 a : 10; u8 b : 6; u16 c : 10; u8 d : 6; u16 e : 10; u8 f : 6; } h; } PosDesc10_6;
typedef struct { u8 v; } __attribute__((packed)) UiFlagByte;
typedef struct { u8 b; } __attribute__((packed)) ArticleUiRecord;

typedef struct PairAE { u32 w[2]; } PairAE;
typedef struct VecAE { u32 n; PairAE data[1]; } VecAE;
inline static int emptyAE(VecAE *v) { int r = 0; if (v->n == 0) r = 1; return r; }
inline static PairAE *atAE(VecAE *v, u32 i) { return (PairAE *) (((u8 *) v) + ((i * 8) + 4)); }
inline static PairAE *copyAE(PairAE *first, PairAE *last, PairAE *dst) {
  i32 n;
  if (first != last) { n = last - first; while (n > 0) { *(dst++) = *(first++); n--; } }
  return dst;
}
/* eraseAE drops the oldest entry, shifting the rest down (STL erase(begin)). */
inline static void eraseAE(VecAE *v) {
  PairAE *end;
  if (v->n) { end = atAE(v, v->n); if (atAE(v, 1) != end) copyAE(atAE(v, 1), end, atAE(v, 0)); v->n--; }
}
inline static void pushAE(VecAE *v, PairAE *p) {
  PairAE *d;
  if (v->n <= 3) { d = atAE(v, v->n); if (d) *d = *p; v->n++; }
}
inline static PairAE *fillAE(PairAE *a, PairAE *b, PairAE *p) {
  while (a != b) *(a++) = *p;
  return a;
}
inline static PairAE *fillnAE(PairAE *a, u32 n, PairAE *p) {
  while (n) { *(a++) = *p; n--; }
  return a;
}
/* resizeAE to n copies of p; the shrink branch walks a pointer to the old
 * end instead of subtracting (spelling kept for the byte-exact match). */
inline static void resizeAE(VecAE *v, u32 n, PairAE *p) {
  PairAE *a; PairAE *b; PairAE *d; u32 count; u32 old;
  if (n > v->n) {
    fillAE(atAE(v, 0), atAE(v, v->n), p);
    { u32 offset = v->n * 8 + 4; count = n - v->n; d = (PairAE *)((u8 *)v + offset); }
    while (count) { if (d) *d = *p; count--; d++; }
    v->n = n;
  } else {
    { PairAE *e; PairAE *limit; u32 z; e=fillnAE(atAE(v,0),n,p);
    b=atAE(v,v->n); z=0; limit=b; a=e; count=*(volatile u32*)&v->n; if(a!=limit) do ++a; while(a!=limit); a=e; limit=b; v->n=count-(limit-a)+z; }
  }
}
/* maxAE: *max = max(*max, newest entry's w[component]). */
inline static void maxAE(u32 *max, VecAE *v, u32 component) {
  u32 x = *max; u32 y = ((u32 *) atAE(v, v->n - 1))[component];
  if (x < y) *max = y;
}
/* func_0809A8A4: end-of-tick roll of the object's two bounded 4-entry
 * sample vectors of 8-byte pairs: the "current" vector at obj+8 and the
 * rolling "history" vector at obj+0xFC. The newest sample of each
 * non-empty vector is folded into the running maxima at obj+0x120/+0x124
 * (current) and obj+0x128/+0x12C (history); the history is trimmed to its
 * last three entries, a fresh {0,0} sample is appended to it, and the
 * current vector is reset to a single {0,0} sample for the next tick. */
void func_0809A8A4(u8 *p) {
  VecAE *current; VecAE *history; PairAE *zeroPtr; u32 y; u32 x; PairAE z; PairAE q;
  current = (VecAE *) (p + 8);
  if (!emptyAE(current)) {
    maxAE((u32 *) (p + 0x120), current, 0);
    maxAE((u32 *) (p + 0x124), current, 1);
  }
  ;
  if (!emptyAE((VecAE *) (p + 0xfc))) {
    maxAE((u32 *) (p + 0x128), (VecAE *) (p + 0xfc), 0);
    maxAE((u32 *) (p + 0x12c), (VecAE *) (p + 0xfc), 1);
    if (1) { }
  }
  history = (VecAE *) (p + 0xfc);
  zeroPtr = &q;
  while (history->n > 3) {
    history = (VecAE *) (p + 0xfc);
    eraseAE(history);
  }
  z.w[0] = 0; z.w[1] = 0;
  pushAE((VecAE *) (p + 0xfc), &z);
  q.w[1] = (q.w[0] = 0);
  resizeAE((VecAE *) (p + 8), 1, &q);
}
